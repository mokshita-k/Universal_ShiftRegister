module universal_shiftregister #(
    parameter width = 4
)
(
    input clk,rst,
    input [1:0] opcode,
    input [width-1:0] P_in,
    input SR_in,
    input SL_in,
    output reg S_out,
    output [width-1:0] P_out
);

reg [width-1:0] D;

assign P_out = D;

always@(posedge clk) begin 
    if(rst) begin 
        D <= {width{1'b0}};
        S_out <= 1'b0;
    end
    else begin 
        case(opcode) 
        2'b00: begin 
        end
        2'b01: begin 
            D <= D >> 1;
            D[width-1] <= SR_in;
            S_out <= D[0];
        end
        2'b10: begin 
            D <= D << 1;
            D[0] <= SL_in;
            S_out <= D[width-1];
        end
        2'b11: begin 
            D <= P_in;
        end
        default: begin 
            S_out <= 1'bx;
            D <= {width{1'bx}};
        end
        endcase
    end
end

endmodule
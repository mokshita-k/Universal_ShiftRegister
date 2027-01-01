module universal_shiftregister #(
    parameter width = 4
)
(
    input clk,rst,
    input [1:0] opcode,
    input [width-1:0] P_in,
    input SR_in,
    input SL_in,
    output reg [width-1:0] P_out
);

always@(posedge clk) begin 
    if(rst) begin 
        P_out <= {width{1'b0}};
    end
    else begin 
        case(opcode) 
        2'b00: begin 
            P_out <= P_out;
        end
        2'b01: begin 
            P_out <= P_out >> 1;
            P_out[width-1] <= SR_in;
        end
        2'b10: begin 
            P_out <= P_out << 1;
            P_out[0] <= SL_in;
        end
        2'b11: begin 
            P_out <= P_in;
        end
        default: begin 
            P_out <= {width{1'bx}};
        end
        endcase
    end
end
endmodule
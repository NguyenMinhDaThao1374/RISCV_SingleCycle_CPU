module debounce #(
    parameter CNT_MAX = 1_000_000  // 20ms @ 50MHz (50e6 * 0.02)
)(
    input wire clk,         // clock h? th?ng 50MHz
    input wire rst,         // reset ??ng b?
    input wire noisy_in,    // t�n hi?u t? n�t nh?n (raw)
    output reg clean_out    // t�n hi?u ?� l?c
);
    reg [31:0] counter;
    reg stable_state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stable_state <= 1;
            clean_out <= 0;
            counter <= 0;
        end else begin
            if (noisy_in != stable_state) begin
                // N?u c� thay ??i, ??m th?i gian gi? ?n ??nh
                counter <= counter + 1;
                if (counter >= CNT_MAX) begin
                    stable_state <= noisy_in;
                    clean_out <= noisy_in;
                    counter <= 0;
                end
            end else begin
                // N?u kh�ng thay ??i, reset b? ??m
                counter <= 0;
            end
        end
    end
endmodule


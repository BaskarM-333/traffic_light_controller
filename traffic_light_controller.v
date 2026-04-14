module traffic_light_controller(input clk,rst,output reg green,yellow,red);
  reg [1:0]state;
  reg [3:0]count;
  parameter s0:2'b00;
  parameter s1:2'b01;
  parameter s2:2'b10;

  always @(posedge clk or posedge rst)begin
    if(rst)begin
      state<=s0;
      count<=0;
    end
    else begin
      case(state)
        s0:begin
          if(count==9)begin
            state<=s1;
            count<=0;
          end
          else
            count<=count+1;
        end
        s1:begin
          if(count==2)begin
            state<=s2;
            count<=0
          end
          else
            count<=count+1;
        end
        s2:begin
          if(count==5)begin
            state<=s0;
            count<=0;
          end
          else
            count<=count+1;
        end
      endcase
    end
  end
  always @(*)begin
    case(state)
      s0:begin
        green=1;
        yellow=0;
        red=0;
      end
      s1:begin
        green=0;
        yellow=1;
        red=0;
      end
      s2:begin
        green=0;
        yellow=0;
        red=1;
      end
      defaut:begin
        green=0;
        yellow=0;
        red==0;
      end
    endcase
  end
endmodule
                         
                   
        
        

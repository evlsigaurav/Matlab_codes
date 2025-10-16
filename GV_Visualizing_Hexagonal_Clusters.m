    clear all; 
    close all;
    
    % Prompt user to enter input parameters (Cluster size 'N' and Cell Radius 'R') 
      Prompt= 'Enter the cluster size (only allowed cluster values 1,3,7):';
      numberOfHexagons = input(Prompt )
    
      Prompt= 'Enter the cell radius (mtrs):';
      r = input(Prompt )
  
    % For each hexagon in a cluster, define the vertices.
      x = zeros(numberOfHexagons, 7);
      y = zeros(numberOfHexagons, 7);
 
    % Define a linearly spaced angle space for each vertices of a hexagon 
      angles = linspace(0, 360, 7);

  % First create and draw the hexagons.      
      if numberOfHexagons == 1
        x(1, :) = (r * cosd(angles)); % Assign x coordinates
        y(1, :) = (r * sind(angles)); % Assign y coordinates
        plot(x(1, :), y(1, :),'--', 'LineWidth', 2);
        fill(x(1, :),y(1, :),'r')
      
      elseif numberOfHexagons == 3
          for h = 1 : numberOfHexagons
            if h==1
               x(h, :) = (r * cosd(angles)); % Assign x coordinates
               y(h, :) = (r * sind(angles)); % Assign y coordinates
               plot(x(h, :), y(h, :),'--', 'LineWidth', 2);
               fill(x(h, :),y(h, :),'r')
            end
            if h==2
              x(h, :) = (r * cosd(angles)); % Assign x coordinates
              y(h, :) = (r * sind(angles))+(r*sqrt(3)); % Assign y coordinates
              plot(x(h, :), y(h, :),'--', 'LineWidth', 2);
              fill(x(h, :),y(h, :),'g')
            end
            if h==3
              x(h, :) = (r * cosd(angles))+(r*1.5); % Assign x coordinates
              y(h, :) = (r * sind(angles))+(r*sqrt(3)/2); % Assign y coordinates
              plot(x(h, :), y(h, :), '--', 'LineWidth', 2);
              fill(x(h, :),y(h, :),'b')
            end 
            hold on
          end  
       elseif numberOfHexagons == 7
          for h = 1 : numberOfHexagons
        if h==1
            x(h, :) = (r * cosd(angles)); % Assign x coordinates
            y(h, :) = (r * sind(angles)); % Assign y coordinates
            plot(x(h, :), y(h, :),'--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'y')
        end
        if h==2
            x(h, :) = (r * cosd(angles)); % Assign x coordinates
            y(h, :) = (r * sind(angles))+(r*sqrt(3)); % Assign y coordinates
            plot(x(h, :), y(h, :),'--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'m')
        end
        if h==3
            x(h, :) = (r * cosd(angles))+(r*1.5); % Assign x coordinates
            y(h, :) = (r * sind(angles))+(r*sqrt(3)/2); % Assign y coordinates
            plot(x(h, :), y(h, :), '--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'c')
        end
        if h==4
            x(h, :) = (r * cosd(angles))+(r*1.5); % Assign x coordinates
            y(h, :) = (r * sind(angles))-(r*sqrt(3)/2); % Assign y coordinates
            plot(x(h, :), y(h, :), '--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'r')
        end
        if h==5
            x(h, :) = (r * cosd(angles)); % Assign x coordinates
            y(h, :) = (r * sind(angles))-(r*sqrt(3)); % Assign y coordinates
            plot(x(h, :), y(h, :), '--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'g')
        end
        if h==6
            x(h, :) = (r * cosd(angles))-(r*1.5); % Assign x coordinates
            y(h, :) = (r * sind(angles))-(r*sqrt(3)/2); % Assign y coordinates
            plot(x(h, :), y(h, :), '--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'b')
        end
        if h==7
            x(h, :) = (r * cosd(angles))-(r*1.5); % Assign x coordinates
            y(h, :) = (r * sind(angles))+(r*sqrt(3)/2); % Assign y coordinates
            plot(x(h, :), y(h, :), '--', 'LineWidth', 2);
            fill(x(h, :),y(h, :),'w')
        end
        hold on
        end        
    end
axis equal
grid on;
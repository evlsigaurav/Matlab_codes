num=input('enter the number = ')

flag=1

if mod(num,2)==1
    i=3
    while i<num-1
        if mod(num,i)==0
            flag=0;
            
        end
        i = i+2
        
    end
    
    
else
    
    display('not prime')
end

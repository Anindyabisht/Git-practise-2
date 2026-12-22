for i in range(3,10,2):
    
    if i>7:
        print("current element",{i})
        break
    else   :
        print("outer loop")
        for j in  range(7,10,1): 
            print("outer loop",{j})
 
 
 
 
 
 
 
 
 
 
'''
#try except b block simple output
try:
    numerator=float(input("enter the input:"))
    denominator=float(input("enter the input:"))

    result=numerator/denominator
    print(result)
except: #silently pass the error pass is a placeholder it does nothing whwen executed
    pass

except ZeroDivisionError :
    print("error handeled")
    
finally:
    result1=numerator*denominator
    print(result1)




#IN INCREASING ORDER
try:
    
    number=int(input("enter a number:"))
    color=int(input("enter the ending digit:"))
    
    #intiating so that it does not become infinite loop

    while number < color:   #running a variable 
        result=number-color
        print("subtraction:",result)
        number+=1 #incrementing count
          
    else:
        addition=number+color
        print("addition:",addition)        
except SyntaxError :
    print("proceed further")
    
finally:
#IN DECREASING  ORDER
    start=8

    while start > 0:
        print(start)
        start -= 1 
'''
    
    
    
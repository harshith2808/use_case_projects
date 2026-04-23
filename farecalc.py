vechile={
    'economy':10,
    'premium':18,
    'suv':25
    }
    
def calculate_fare(km,vechile_type,hour):
    if vechile_type not in vechile:
        return None
    fare=km*vechile[vechile_type]
    if 17<=hour<=20:
        return fare*1.5
    else:
        return fare

try:
    km=float(input("Enter kms: "))
    hour=int(input("Enter hour in (0-23) format: "))
    vechile_type=input("Enter vechile type: ")
    
    fare=calculate_fare(km,vechile_type,hour)
    if fare is None:
        print("The Vechile type you selected is not available")
    else:
        print("Printing Reciept......")
        print("Distance: ", km)
        print("Vechile: ", vechile_type)
        print("Fare: ", fare)
        
except:
    print("Invalid Input")
        
        
        
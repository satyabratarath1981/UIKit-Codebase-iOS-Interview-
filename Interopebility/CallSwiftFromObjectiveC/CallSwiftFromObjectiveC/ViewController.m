//
//  ViewController.m
//  CallSwiftFromObjectiveC
//
//  Created by Satyabrata Rath on 06/12/24.
//

#import "ViewController.h"
#import "CallSwiftFromObjectiveC-Swift.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self testSwiftClass];
    
}

- (void)testSwiftClass {
    MySwift *swiftInstance = [[MySwift alloc]init];
    NSLog(@"Result: %@", swiftInstance.swiftProperty);
    NSString *result = [swiftInstance swiftFunctionWithSwiftArgument:@"ObjectiveC Project"];
    NSLog(@"Result: %@", result);
}

@end

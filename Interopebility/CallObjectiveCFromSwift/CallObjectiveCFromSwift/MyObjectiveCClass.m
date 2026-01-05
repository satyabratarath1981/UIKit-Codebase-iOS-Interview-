//
//  MyObjectiveCClass.m
//  CallObjectiveCFromSwift
//
//  Created by Satyabrata Rath on 06/12/24.
//

#import "MyObjectiveCClass.h"

@implementation MyObjectiveCClass

- (instancetype)initWithValue:(NSString *)value {
    self = [super init];
    if(self) {
        _someProperty = value;
    }
    return self;
}

- (NSString *)someFunction:(NSString *)someArgument {
    return [NSString stringWithFormat:@"Call ObjectiveC Function From %@", someArgument];
}

@end

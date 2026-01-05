//
//  MyObjectiveCClass.h
//  CallObjectiveCFromSwift
//
//  Created by Satyabrata Rath on 06/12/24.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MyObjectiveCClass : NSObject
@property(nonatomic, strong) NSString *someProperty;

- (instancetype)initWithValue:(NSString *)value;
- (NSString *)someFunction:(NSString *)someArgument;

@end

NS_ASSUME_NONNULL_END

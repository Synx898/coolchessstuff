#import "openings.h"

NSString *DetectOpening(NSString *uciSeq) {
    if (!uciSeq.length) return nil;

    static NSDictionary<NSString *, NSString *> *sTable = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        sTable = @{
            @"e2e4 e7e5":                                   @"Open Game",
            @"e2e4 e7e5 g1f3 b8c6 f1b5":                    @"Ruy Lopez",
            @"e2e4 e7e5 g1f3 b8c6 f1b5 a7a6":               @"Ruy Lopez, Closed",
            @"e2e4 e7e5 g1f3 b8c6 f1b5 g8f6":               @"Ruy Lopez, Berlin",
            @"e2e4 e7e5 g1f3 b8c6 f1c4":                    @"Italian Game",
            @"e2e4 e7e5 g1f3 b8c6 d2d4":                    @"Scotch Game",
            @"e2e4 e7e5 g1f3 g8f6":                         @"Petrov Defense",
            @"e2e4 e7e5 g1f3 f8c5":                         @"Giuoco Piano",
            @"e2e4 e7e5 b1c3":                              @"Vienna Game",
            @"e2e4 e7e5 f2f4":                              @"King's Gambit",
            @"e2e4 c7c5":                                   @"Sicilian Defense",
            @"e2e4 c7c5 c2c3":                              @"Sicilian, Alapin",
            @"e2e4 c7c5 b1c3":                              @"Sicilian, Closed",
            @"e2e4 c7c5 g2g3":                              @"Sicilian, Fianchetto",
            @"e2e4 c7c5 g1f3 b8c6":                         @"Sicilian, Old",
            @"e2e4 c7c5 g1f3 d7d6":                         @"Sicilian, Open",
            @"e2e4 c7c5 g1f3 e7e6":                         @"Sicilian, French",
            @"e2e4 c7c5 g1f3 d7d6 d2d4 c5d4 g1d4 g8f6 b1c3 a7a6": @"Sicilian, Najdorf",
            @"e2e4 e7e6":                                   @"French Defense",
            @"e2e4 c7c6":                                   @"Caro-Kann Defense",
            @"e2e4 d7d6":                                   @"Pirc Defense",
            @"e2e4 d7d5":                                   @"Scandinavian Defense",
            @"e2e4 g8f6":                                   @"Alekhine Defense",
            @"d2d4 d7d5":                                   @"Closed Game",
            @"d2d4 d7d5 c2c4":                              @"Queen's Gambit",
            @"d2d4 d7d5 c2c4 e7e6":                         @"Queen's Gambit Declined",
            @"d2d4 d7d5 c2c4 c7c6":                         @"Slav Defense",
            @"d2d4 d7d5 c2c4 d5c4":                         @"Queen's Gambit Accepted",
            @"d2d4 d7d5 c1f4":                              @"London System",
            @"d2d4 g8f6 c1f4":                              @"London System",
            @"d2d4 g8f6":                                   @"Indian Defense",
            @"d2d4 g8f6 c2c4 e7e6":                         @"Indian, Queen's",
            @"d2d4 g8f6 c2c4 e7e6 b1c3 f8b4":               @"Nimzo-Indian Defense",
            @"d2d4 g8f6 c2c4 g7g6":                         @"King's Indian / Grünfeld",
            @"d2d4 g8f6 g1f3 g7g6":                         @"King's Indian Attack",
            @"d2d4 f7f5":                                   @"Dutch Defense",
            @"c2c4":                                        @"English Opening",
            @"c2c4 e7e5":                                   @"English, Reversed Sicilian",
            @"c2c4 g8f6":                                   @"English, Anglo-Indian",
            @"g1f3 d7d5 c2c4":                              @"Réti Opening",
            @"f2f4":                                        @"Bird's Opening",
        };
    });

    NSString *seq = [uciSeq stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    __block NSString *best = nil;
    __block NSUInteger bestLen = 0;
    [sTable enumerateKeysAndObjectsUsingBlock:^(NSString *k, NSString *v, BOOL *stop) {
        if ([seq hasPrefix:k] && k.length > bestLen) {
            best = v;
            bestLen = k.length;
        }
    }];
    return best;
}

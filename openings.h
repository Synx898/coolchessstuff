#import <Foundation/Foundation.h>

#ifdef __cplusplus
extern "C" {
#endif

/// Returns the name of the longest matching chess opening for a space-separated
/// UCI move sequence (e.g. @"e2e4 e7e5 g1f3 b8c6 f1b5"), or nil if none matches.
NSString *DetectOpening(NSString *uciSeq);

#ifdef __cplusplus
}
#endif

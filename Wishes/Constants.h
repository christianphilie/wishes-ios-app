//
//  Constants.h
//  Wishes
//
//  Created by Christian Hoffmann on 09.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#ifndef Wishes_Constants_h
#define Wishes_Constants_h

#define ITUNES_SEARCH_FORMAT_STRING @"https://itunes.apple.com/search?country=%@&term=%@&media=%@&entity=%@&limit=%d"
#define WIKIMEDIA_SEARCH_FORMAT_STRING @"http://%@.wikipedia.org/w/api.php?format=json&action=query&generator=images&titles=%@"
#define WIKIMEDIA_IMAGE_QUERY_FORMAT_STRING @"http://%@.wikipedia.org/w/api.php?format=json&action=query&titles=%@&prop=imageinfo&iiprop=url"

#define GOOGLE_SEARCH_FORMAT_STRING @"http://www.google.com/search?&q=%@+%@"

#define SHARE_TEXT_FORMAT_STRING @"I wish to %@: %@ (http://wishesapp.net)"

#define IMAGE_MAX_SIZE 320
#define THUMBNAIL_MAX_SIZE 184
#define IMAGE_JPEG_QUALITY 0.75
#define THUMBNAIL_JPEG_QUALITY 0.75

#define COLLECTION_VIEW_BORDER_WIDTH 16.0
#define TABLE_VIEW_BORDER_WIDTH 12.0

#endif

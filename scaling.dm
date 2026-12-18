#define TILE_WIDTH 16
#define TILE_HEIGHT 16
#define MAX_VIEW_TILES 400
#define ceil(x) (-round(-x))
client
    var
        view_width
        view_height
        buffer_x
        buffer_y
        map_width
        map_height
        map_zoom
        list/resize_listeners = list()

    verb
        onResize()
            set hidden = 1
            set waitfor = 0
            var/sz = winget(src,"map","size")
            map_width = text2num(sz)
            map_height = text2num(copytext(sz,findtext(sz,"x")+1,0))
            // Asked too early the control reports nothing; sizing the view
            // from that would set it to 0x0 and leave the map unusable.
            if(!map_width || !map_height) return
            map_zoom = 1
            view_width = ceil(map_width/TILE_WIDTH)
            if(!(view_width%2)) ++view_width
            view_height = ceil(map_height/TILE_HEIGHT)
            if(!(view_height%2)) ++view_height

            while(view_width*view_height>MAX_VIEW_TILES)
                view_width = ceil(map_width/TILE_WIDTH/++map_zoom)
                if(!(view_width%2)) ++view_width
                view_height = ceil(map_height/TILE_HEIGHT/map_zoom)
                if(!(view_height%2)) ++view_height

            buffer_x = ceil((view_width*TILE_WIDTH - map_width/map_zoom)/2)
            buffer_y = ceil((view_height*TILE_HEIGHT - map_height/map_zoom)/2)

            src.view = "[view_width]x[view_height]"

            for(var/d in resize_listeners)
                d:onResize(src)

            winset(src,"map","zoom=[map_zoom*1.85]")
package haxe.ui.core;

import haxe.ui.components.Image;
import haxe.ui.components.Label;
import haxe.ui.containers.HBox;
import haxe.ui.util.Color;

class BasicItemRenderer extends ItemRenderer {
    private var _icon:Image;
    private var _label:Label;
    public function new() {
        super();

        var hbox:HBox = new HBox();
        hbox.addClass("basic-renderer-container");

        _icon = new Image();
        _icon.id = "icon";
        _icon.addClass("basic-renderer-icon");
        _icon.verticalAlign = "center";
        _icon.hide();
        hbox.addComponent(_icon);

        _label = new Label();
        _label.id = "text";
        _label.addClass("basic-renderer-label");
        _label.verticalAlign = "center";
        _label.hide();
        hbox.addComponent(_label);

        addComponent(hbox);
    }

    private override function updateValues(value:Dynamic, fieldList:Array<String> = null, currentRecursionLevel:Null<Int> = 0) {
        super.updateValues(value, fieldList, currentRecursionLevel);

        if (_label.text != null) {
            _label.show();
        } else {
            _label.hide();
        }

        if (_icon.resource != null) {
            _icon.show();
        } else {
            _icon.hide();
        }

        if (value != null) {
            #if cs
            // The data is not always Haxe's own object: a list of strings, or a Class reached
            // through nested data (updateValues walks into it). Reading a field such an object
            // lacks through Dynamic throws on C#, where every other target answers null.
            var color:Dynamic = Reflect.field(value, "color");
            var bold:Dynamic = Reflect.field(value, "bold");
            var italic:Dynamic = Reflect.field(value, "italic");
            var underline:Dynamic = Reflect.field(value, "underline");
            #else
            var color:Dynamic = value.color;
            var bold:Dynamic = value.bold;
            var italic:Dynamic = value.italic;
            var underline:Dynamic = value.underline;
            #end
            if (color != null) {
                _label.customStyle.color = Color.fromString(color);
            }
            if (bold != null) {
                _label.customStyle.fontBold = (Std.string(bold) == "true");
            }
            if (italic != null) {
                _label.customStyle.fontItalic = (Std.string(italic) == "true");
            }
            if (underline != null) {
                _label.customStyle.fontUnderline = (Std.string(underline) == "true");
            }
        }
    }
}

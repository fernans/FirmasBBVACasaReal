package  {
	
	import flash.display.Sprite;
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.net.NetStream;
	import flash.net.NetConnection;
	import flash.events.AsyncErrorEvent;
	import flash.events.NetStatusEvent;
	import flash.media.Video;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import flash.ui.Mouse;
	import flash.system.Capabilities;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.geom.Rectangle;
	import flash.events.MouseEvent;
	import flash.geom.Point;
	import flash.display.Graphics;
	import flash.net.FileReference;
	import flash.geom.Matrix;
	import com.adobe.images.PNGEncoder;
	import flash.utils.ByteArray;
	import flash.filesystem.File;
	import flash.filesystem.FileStream;
	import flash.filesystem.FileMode;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.desktop.NativeApplication;
	
	
	public class Firmas extends Sprite {
		
		const LINE_WIDTH:Number=5;
		const LINE_COLOR:uint = 0xFF000000;		// ARGB
		
		const status_libro:Number=0;
		const status_firma1:Number=1;
		const status_firma2:Number=2;
		const status_espera:Number=3;
		
		var status:Number=status_libro;
		
		var nc:NetConnection;
		var ns:NetStream;
		var video:Video;
		
		var firma1:Sprite=new Sprite();
		var firma2:Sprite=new Sprite();
		var pintando:Boolean=false;
		var last:Point=null;
		
		public function Firmas() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event) {
			if (!Capabilities.isDebugger) {
				Mouse.hide();
			}
			stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.scaleMode = StageScaleMode.EXACT_FIT;
			
			nc = new NetConnection();
			nc.connect(null);
			ns = new NetStream(nc);
			ns.client=this;
			ns.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
			
			video=new Video(1920,1080);
			video.attachNetStream(ns);
			stage.addEventListener(MouseEvent.CLICK, videoClick);

			dummy.addChild(firma1);
			dummy.addChild(firma2);
			this.addChild(video);
			
			
			ns.play("./data/libro.mov");
			ns.pause();
			
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
			
			stage.addEventListener(MouseEvent.MOUSE_DOWN, down);
			stage.addEventListener(MouseEvent.MOUSE_UP, up);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, move);
		}
		
		
		public function videoClick(e:Event) {
			if (status==status_libro) {
				ns.resume();
			}
		}

		public function tecla(e:KeyboardEvent) {
			if (e.keyCode==Keyboard.SPACE) {
				switch(status) {
						case status_libro:
							ns.resume();
							break;
						case status_firma1:
							status=status_firma2;
							break;
						case status_firma2:
							status=status_espera;
							guardarImagenes();
							break;
						/*
						case status_espera:
							restart();
							break;
						//*/
				}
			}
			
			if (e.keyCode==Keyboard.BACKSPACE) {
				switch(status) {
						case status_libro:
							ns.pause();
							ns.seek(0);
							break;
						case status_firma1:
							firma1.graphics.clear();
							break;
						case status_firma2:
							if (firma2.width==0 && firma2.height==0) {status=status_firma1;tecla(e);}
							firma2.graphics.clear();
							break;
						case status_espera:
							restart();
							break;
				}
			}
			
			if (e.keyCode==Keyboard.ESCAPE) {
				NativeApplication.nativeApplication.exit();
			}
		}
		
		
		public function restart() {
			status=status_libro;
			firma1.graphics.clear();
			firma2.graphics.clear();
			firma1.visible=true;
			firma2.visible=true;
			ns.pause();
			ns.seek(0);
			video.visible=true;
			pintando=false;
		}
		
		public function guardarImagenes() {
			// guardar imagenes a disco
			var file:File;
			var stream:FileStream;
			var bounds:Rectangle;
			var bmd:BitmapData;
			var m:Matrix
			var ba:ByteArray
			var target:Sprite;
			
			target=firma1;
			bounds = target.getBounds(target);
			bmd = new BitmapData(bounds.width, bounds.height, true, 0x0);
			m = new Matrix(1, 0, 0, 1, -bounds.x, -bounds.y);
			bmd.draw(target, m, null, null, null, true);			
			ba = PNGEncoder.encode(bmd);
			file = new File(File.applicationDirectory.resolvePath("firmas/Firma1.png").nativePath);
			stream=new FileStream();
			stream.open(file, FileMode.WRITE);
			stream.writeBytes(ba);
			stream.close();
			
			target=firma2;
			bounds = target.getBounds(target);
			bmd = new BitmapData(bounds.width, bounds.height, true, 0x0);
			m = new Matrix(1, 0, 0, 1, -bounds.x, -bounds.y);
			bmd.draw(target, m, null, null, null, true);			
			ba = PNGEncoder.encode(bmd);
			file = new File(File.applicationDirectory.resolvePath("firmas/Firma2.png").nativePath);
			stream=new FileStream();
			stream.open(file, FileMode.WRITE);
			stream.writeBytes(ba);
			stream.close();
			
		}
		
		
		
		public function down(e:MouseEvent) {
			pintando=true;
			var gr:Graphics=null;
			if (status==status_firma1) gr=firma1.graphics;
			else if (status==status_firma2) gr=firma2.graphics;
			if (gr!=null) {
				gr.lineStyle(LINE_WIDTH,LINE_COLOR);
				gr.moveTo(e.stageX,e.stageY);
			}
		}
		
		public function up(e:MouseEvent) {
			pintando=false;
			var gr:Graphics=null;
			if (status==status_firma1) gr=firma1.graphics;
			else if (status==status_firma2) gr=firma2.graphics;
			if (gr!=null) gr.lineTo(e.stageX,e.stageY);
		}
		
		public function move(e:MouseEvent) {
			if (pintando) {
				var gr:Graphics=null
				if (status==status_firma1) gr=firma1.graphics;
				else if (status==status_firma2) gr=firma2.graphics;
				if (gr!=null) gr.lineTo(e.stageX,e.stageY);				
			}
		}
		
		
		// ================================================= METADATAS ===============================
		public function onXMPData(infoObject:Object):void {}
		function asyncErrorHandler(event:AsyncErrorEvent):void {
			trace("asyncErrorHandler: "+event.text);  // this will handle any errors with video playback  
		}
		public function onMetaData(newMeta:Object):void {  
			//trace("Metadata: duration=" + newMeta.duration + " width=" + newMeta.width + " height=" + newMeta.height + " framerate=" + newMeta.framerate);  // traces what it says  
			//duration = newMeta.duration;  // set the duration variable to the newMeta's duration 
		}
		public function onPlayStatus(status:Object):void {}
		public function netStatus(event:NetStatusEvent):void  { 
			//trace(event.info.code);  // this will handle any events that are fired when the video is playing back  
			switch(event.info.code)  //  switch statement to handle the various events with the NetConnection  
			{  
				/*
				case "NetStream.Buffer.Full":  //  when our buffer is full fire the code below  
				break;
				//*/
				/*
				case "NetStream.Buffer.Empty":  //  when our buffer is empty fire the code below  
					ns.bufferTime = 10;  // set buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  // tween videoPreloaders alpha to 1  
				break;  
				/*
				case "NetStream.Play.Start":  //  when our video starts playing we fire the code below  
					if (this.activeVideo1) {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:0,onUpdate:fadeAudio});
					} else {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:1,onUpdate:fadeAudio});
					}
				break; 
				/*
				case "NetStream.Seek.Notify":  // when you seek with the scrubber it sends a notify signal of the time  
					ns.bufferTime = 10;  // set the buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  //  tween videoPreloaders alpha to 1  
				break;  
				case "NetStream.Seek.InvalidTime":  // when you release the scrubber ahead of the video that has been loaded, you get this error.  it will jump you back to the last frame that has been loaded  
					ns.bufferTime = 10;  // set the buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  //  tween videoPreloaders alpha to 1  
				break;  
				case "NetStream.Buffer.Flush":
					if (tns==ns1) this.flushed1=true;
					if (tns==ns2) this.flushed2=true;
				break;
				//*/
				case "NetStream.Play.Stop":  // when you reach the end of the video  
					//Tweener.addTween(videoPreloader, {alpha:0, time:.3});  //  tween videoPreloaders alpha to 0  
					var ns:NetStream=(event.target as NetStream);
					//if (ns!=null) {ns.pause();ns.seek(0);} // pause to first frame
					if (ns!=null) {
							video.visible=false;
							status=status_firma1;
							// rewind and loop
							//ns.pause();  // pause the video
							//ns.seek(0);  // seek the video to the first frame
							//ns.resume();
					}
					
				break;  
			}  
		} 
		// ================================================= METADATAS ===============================
		
	}
	
}

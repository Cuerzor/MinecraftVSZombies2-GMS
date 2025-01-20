var keyFrameStart,keyFrameEnd,frameCount,keyFrame,frameData,i,value = argument0;

			if is_skip_over(actionFrame,value,15) 
				audio_play_sound(sndRoar,10,0)

            keyFrame[0]=0
            
            //image_angle
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=0

            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    image_angle=action_run(keyFrameStart,keyFrameEnd,4,image_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd image_a=image_angle
                }
            }
            
            //Head
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=-45

            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    head_angle=action_run(keyFrameStart,keyFrameEnd,4,head_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd head_a=head_angle
                }
            }
            
            //Body
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=-45

            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    body_angle=action_run(keyFrameStart,keyFrameEnd,4,body_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd body_a=body_angle
                }
            }
            
            //RUarm
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=-75
            
            keyFrame[2]=30
            frameData[2]=90
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    RUarm_angle=action_run(keyFrameStart,keyFrameEnd,4,RUarm_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd RUarm_a=RUarm_angle
                }
            }
            
            //LUarm
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=-75
            
            keyFrame[2]=30
            frameData[2]=90
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    LUarm_angle=action_run(keyFrameStart,keyFrameEnd,4,LUarm_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd LUarm_a=LUarm_angle
                }
            }
            
            //RLarm
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=-22.5
            
            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    RLarm_angle=action_run(keyFrameStart,keyFrameEnd,4,RLarm_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd RLarm_a=RLarm_angle
                }
            }
            
            //LLarm
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=-22.5
            
            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    LLarm_angle=action_run(keyFrameStart,keyFrameEnd,4,LLarm_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd LLarm_a=LLarm_angle
                }
            }
            
            //RUleg
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=0
            
            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    RUleg_angle=action_run(keyFrameStart,keyFrameEnd,4,RUleg_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd RUleg_a=RUleg_angle
                }
            }
            
            //LUleg
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=0
            
            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    LUleg_angle=action_run(keyFrameStart,keyFrameEnd,4,LUleg_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd LUleg_a=LUleg_angle
                }
            }
            
            //RLleg
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=0
            
            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){
                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    RLleg_angle=action_run(keyFrameStart,keyFrameEnd,4,RLleg_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd RLleg_a=RLleg_angle
                }
            }
            
            //LLleg
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=0
            
            keyFrame[2]=30
            frameData[2]=0
            for(i=1;i<=frameCount;i+=1){

                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    LLleg_angle=action_run(keyFrameStart,keyFrameEnd,4,LLleg_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd LLleg_a=LLleg_angle
                }

            }
            
            //legheight
            
            frameCount=2
            
            keyFrame[1]=15
            frameData[1]=91
            
            keyFrame[2]=30
            frameData[2]=91
            for(i=1;i<=frameCount;i+=1){

                keyFrameStart=keyFrame[i-1]
                keyFrameEnd=keyFrame[i]
                if actionFrame>=keyFrameStart and actionFrame<=keyFrameEnd{
                    legheight=action_run(keyFrameStart,keyFrameEnd,4,legheight_a,frameData[i],actionFrame)
                    if actionFrame=keyFrameEnd legheight_a=legheight
                }

            }     
            
            if actionFrame>keyFrameEnd {
                action=0
                actionFrame=0
            }
			
			actionFrame += value
            

{
    "header": {
        "releaseVersion": "2025.1.0",
        "fileVersion": "2.0",
        "nodesVersions": {
            "CameraInit": "12.0",
            "DepthMap": "5.0",
            "DepthMapFilter": "4.0",
            "FeatureExtraction": "1.3",
            "FeatureMatching": "2.0",
            "ImageMatching": "2.0",
            "MeshFiltering": "3.0",
            "Meshing": "7.0",
            "PrepareDenseScene": "3.1",
            "StructureFromMotion": "3.3",
            "Texturing": "6.0"
        }
    },
    "graph": {
        "CameraInit_1": {
            "nodeType": "CameraInit",
            "position": [
                0,
                0
            ],
            "parallelization": {
                "blockSize": 0,
                "size": 306,
                "split": 1
            },
            "uid": "56cf03bf9b13587d7059e8406f3b92b2b41f9a12",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "viewpoints": [
                    {
                        "viewId": 38658678,
                        "poseId": 38658678,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0397.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 56786277,
                        "poseId": 56786277,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0360.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 60169356,
                        "poseId": 60169356,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0361.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 61272734,
                        "poseId": 61272734,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0399.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 62188633,
                        "poseId": 62188633,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0362.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 66396461,
                        "poseId": 66396461,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0398.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 155530585,
                        "poseId": 155530585,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0346.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 193579858,
                        "poseId": 193579858,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0217.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 201856102,
                        "poseId": 201856102,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0212.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 201859795,
                        "poseId": 201859795,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0214.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 204247842,
                        "poseId": 204247842,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0215.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 205413111,
                        "poseId": 205413111,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0159.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 205680959,
                        "poseId": 205680959,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0154.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 205761273,
                        "poseId": 205761273,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0155.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 206311355,
                        "poseId": 206311355,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0210.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 208228229,
                        "poseId": 208228229,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0211.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 210382053,
                        "poseId": 210382053,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0158.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 210576688,
                        "poseId": 210576688,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0157.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 211780214,
                        "poseId": 211780214,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0213.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 216764208,
                        "poseId": 216764208,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0156.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 231644494,
                        "poseId": 231644494,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0216.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 237277074,
                        "poseId": 237277074,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0106.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 240369301,
                        "poseId": 240369301,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0108.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 241265975,
                        "poseId": 241265975,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0109.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 242271826,
                        "poseId": 242271826,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0107.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 243310094,
                        "poseId": 243310094,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0103.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 244276622,
                        "poseId": 244276622,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0104.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 246003609,
                        "poseId": 246003609,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0101.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 248170179,
                        "poseId": 248170179,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0105.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 256668298,
                        "poseId": 256668298,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0100.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 293203946,
                        "poseId": 293203946,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0347.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 314266543,
                        "poseId": 314266543,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0345.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 316650833,
                        "poseId": 316650833,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0344.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 318989659,
                        "poseId": 318989659,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0349.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 319072483,
                        "poseId": 319072483,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0024.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 319912864,
                        "poseId": 319912864,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0026.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 321340165,
                        "poseId": 321340165,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0348.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 329409221,
                        "poseId": 329409221,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0025.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 330542349,
                        "poseId": 330542349,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0027.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 337071731,
                        "poseId": 337071731,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0382.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 339010121,
                        "poseId": 339010121,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0383.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 342421603,
                        "poseId": 342421603,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0386.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 345390906,
                        "poseId": 345390906,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0389.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 364275400,
                        "poseId": 364275400,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0387.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 365685696,
                        "poseId": 365685696,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0384.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 366207360,
                        "poseId": 366207360,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0385.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 377721127,
                        "poseId": 377721127,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0028.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 378826281,
                        "poseId": 378826281,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0029.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 393408966,
                        "poseId": 393408966,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0388.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 437362182,
                        "poseId": 437362182,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0080.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 437943249,
                        "poseId": 437943249,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0083.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 454658732,
                        "poseId": 454658732,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0007.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 468412301,
                        "poseId": 468412301,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0081.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 479842410,
                        "poseId": 479842410,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0263.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 483886758,
                        "poseId": 483886758,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0089.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 484285740,
                        "poseId": 484285740,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0088.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 485112590,
                        "poseId": 485112590,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0266.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 485916628,
                        "poseId": 485916628,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0006.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 506757873,
                        "poseId": 506757873,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0001.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 507845180,
                        "poseId": 507845180,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0002.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 514505069,
                        "poseId": 514505069,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0005.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 571467752,
                        "poseId": 571467752,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0359.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 577192448,
                        "poseId": 577192448,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0365.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 577880029,
                        "poseId": 577880029,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0367.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 577897107,
                        "poseId": 577897107,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0358.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 584798751,
                        "poseId": 584798751,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0371.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 587574874,
                        "poseId": 587574874,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0353.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 589797560,
                        "poseId": 589797560,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0372.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 590014978,
                        "poseId": 590014978,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0376.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 590319717,
                        "poseId": 590319717,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0351.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 591243803,
                        "poseId": 591243803,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0373.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 592065583,
                        "poseId": 592065583,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0375.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 592705337,
                        "poseId": 592705337,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0162.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 593567301,
                        "poseId": 593567301,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0374.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 593742547,
                        "poseId": 593742547,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0161.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 593875745,
                        "poseId": 593875745,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0160.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 594222757,
                        "poseId": 594222757,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0350.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 594574470,
                        "poseId": 594574470,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0163.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 594819097,
                        "poseId": 594819097,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0166.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 595841675,
                        "poseId": 595841675,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0364.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 597446439,
                        "poseId": 597446439,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0377.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 597490179,
                        "poseId": 597490179,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0366.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 598682079,
                        "poseId": 598682079,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0363.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 599035172,
                        "poseId": 599035172,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0167.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 602477789,
                        "poseId": 602477789,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0164.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 606445451,
                        "poseId": 606445451,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0168.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 608871253,
                        "poseId": 608871253,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0169.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 634600914,
                        "poseId": 634600914,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0019.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 641723764,
                        "poseId": 641723764,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0010.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 642427262,
                        "poseId": 642427262,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0014.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 644345965,
                        "poseId": 644345965,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0017.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 648976886,
                        "poseId": 648976886,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0015.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 653293516,
                        "poseId": 653293516,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0012.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 697457862,
                        "poseId": 697457862,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0341.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 699801762,
                        "poseId": 699801762,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0342.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 702313063,
                        "poseId": 702313063,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0343.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 797651855,
                        "poseId": 797651855,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0265.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 798925857,
                        "poseId": 798925857,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0264.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 807444149,
                        "poseId": 807444149,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0045.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 810291718,
                        "poseId": 810291718,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0181.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 815463436,
                        "poseId": 815463436,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0140.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 824276742,
                        "poseId": 824276742,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0180.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 824931173,
                        "poseId": 824931173,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0142.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 829317901,
                        "poseId": 829317901,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0141.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 834809132,
                        "poseId": 834809132,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0145.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 834930422,
                        "poseId": 834930422,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0144.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 836211211,
                        "poseId": 836211211,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0146.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 839672347,
                        "poseId": 839672347,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0143.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 851055753,
                        "poseId": 851055753,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0128.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 861410348,
                        "poseId": 861410348,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0127.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 865275519,
                        "poseId": 865275519,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0125.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 875657173,
                        "poseId": 875657173,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0126.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 876826739,
                        "poseId": 876826739,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0114.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 892809033,
                        "poseId": 892809033,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0031.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 896892380,
                        "poseId": 896892380,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0030.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 904367191,
                        "poseId": 904367191,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0129.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 906240949,
                        "poseId": 906240949,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0113.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 918561645,
                        "poseId": 918561645,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0111.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 920930216,
                        "poseId": 920930216,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0112.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 922042191,
                        "poseId": 922042191,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0110.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 925495945,
                        "poseId": 925495945,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0043.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 925799335,
                        "poseId": 925799335,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0119.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 927622958,
                        "poseId": 927622958,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0040.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 928764955,
                        "poseId": 928764955,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0046.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 932597521,
                        "poseId": 932597521,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0115.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 934468398,
                        "poseId": 934468398,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0116.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 934956672,
                        "poseId": 934956672,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0044.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1007222759,
                        "poseId": 1007222759,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0039.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1008177574,
                        "poseId": 1008177574,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0267.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1013384679,
                        "poseId": 1013384679,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0038.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1016196322,
                        "poseId": 1016196322,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0036.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1020191228,
                        "poseId": 1020191228,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0032.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1020807552,
                        "poseId": 1020807552,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0033.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1021566334,
                        "poseId": 1021566334,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0034.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1025992093,
                        "poseId": 1025992093,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0251.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1043192865,
                        "poseId": 1043192865,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0258.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1049100389,
                        "poseId": 1049100389,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0255.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1052047008,
                        "poseId": 1052047008,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0256.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1054543988,
                        "poseId": 1054543988,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0257.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1054867578,
                        "poseId": 1054867578,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0250.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1055527832,
                        "poseId": 1055527832,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0254.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1061383358,
                        "poseId": 1061383358,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0252.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1062819050,
                        "poseId": 1062819050,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0253.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1073015106,
                        "poseId": 1073015106,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0259.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1073887429,
                        "poseId": 1073887429,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0299.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1078551072,
                        "poseId": 1078551072,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0333.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1083539939,
                        "poseId": 1083539939,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0334.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1086831608,
                        "poseId": 1086831608,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0336.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1088090385,
                        "poseId": 1088090385,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0331.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1088303439,
                        "poseId": 1088303439,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0330.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1089294011,
                        "poseId": 1089294011,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0332.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1092411986,
                        "poseId": 1092411986,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0072.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1093185855,
                        "poseId": 1093185855,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0079.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1099692968,
                        "poseId": 1099692968,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0071.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1100491939,
                        "poseId": 1100491939,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0074.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1100598396,
                        "poseId": 1100598396,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0077.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1101162403,
                        "poseId": 1101162403,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0070.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1101262331,
                        "poseId": 1101262331,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0075.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1102594888,
                        "poseId": 1102594888,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0076.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1103023086,
                        "poseId": 1103023086,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0294.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1103827286,
                        "poseId": 1103827286,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0296.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1104528704,
                        "poseId": 1104528704,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0078.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1105132126,
                        "poseId": 1105132126,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0073.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1107249133,
                        "poseId": 1107249133,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0298.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1119813151,
                        "poseId": 1119813151,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0153.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1130793621,
                        "poseId": 1130793621,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0335.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1142497646,
                        "poseId": 1142497646,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0052.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1187862736,
                        "poseId": 1187862736,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0237.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1190472540,
                        "poseId": 1190472540,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0058.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1191329184,
                        "poseId": 1191329184,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0059.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1193786321,
                        "poseId": 1193786321,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0239.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1194999319,
                        "poseId": 1194999319,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0238.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1195607974,
                        "poseId": 1195607974,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0055.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1200452342,
                        "poseId": 1200452342,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0056.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1202598421,
                        "poseId": 1202598421,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0057.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1203412446,
                        "poseId": 1203412446,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0054.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1204865399,
                        "poseId": 1204865399,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0053.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1210336535,
                        "poseId": 1210336535,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0123.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1214248476,
                        "poseId": 1214248476,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0122.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1217996456,
                        "poseId": 1217996456,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0124.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1223461080,
                        "poseId": 1223461080,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0121.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1263946261,
                        "poseId": 1263946261,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0290.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1325016805,
                        "poseId": 1325016805,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0069.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1342469447,
                        "poseId": 1342469447,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0240.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1344668655,
                        "poseId": 1344668655,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0189.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1346960505,
                        "poseId": 1346960505,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0241.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1360850798,
                        "poseId": 1360850798,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0185.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1361319998,
                        "poseId": 1361319998,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0183.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1362809795,
                        "poseId": 1362809795,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0184.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1363688148,
                        "poseId": 1363688148,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0098.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1364589462,
                        "poseId": 1364589462,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0182.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1368862737,
                        "poseId": 1368862737,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0243.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1369093188,
                        "poseId": 1369093188,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0242.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1370388528,
                        "poseId": 1370388528,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0246.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1370565835,
                        "poseId": 1370565835,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0245.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1370873453,
                        "poseId": 1370873453,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0244.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1374317388,
                        "poseId": 1374317388,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0186.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1399294756,
                        "poseId": 1399294756,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0188.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1409703891,
                        "poseId": 1409703891,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0278.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1410115233,
                        "poseId": 1410115233,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0279.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1419754034,
                        "poseId": 1419754034,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0276.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1443447021,
                        "poseId": 1443447021,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0094.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1444534060,
                        "poseId": 1444534060,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0092.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1445229127,
                        "poseId": 1445229127,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0090.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1448950574,
                        "poseId": 1448950574,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0096.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1450858775,
                        "poseId": 1450858775,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0093.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1451804713,
                        "poseId": 1451804713,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0091.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1457968312,
                        "poseId": 1457968312,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0099.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1468934011,
                        "poseId": 1468934011,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0095.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1472027168,
                        "poseId": 1472027168,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0097.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1498634905,
                        "poseId": 1498634905,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0392.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1544541966,
                        "poseId": 1544541966,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0394.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1547224655,
                        "poseId": 1547224655,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0232.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1548515414,
                        "poseId": 1548515414,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0395.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1553725116,
                        "poseId": 1553725116,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0357.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1555848510,
                        "poseId": 1555848510,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0354.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1557284909,
                        "poseId": 1557284909,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0390.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1560239079,
                        "poseId": 1560239079,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0393.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1560256588,
                        "poseId": 1560256588,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0356.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1561517395,
                        "poseId": 1561517395,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0277.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1581074959,
                        "poseId": 1581074959,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0291.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1581422096,
                        "poseId": 1581422096,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0292.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1583524436,
                        "poseId": 1583524436,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0293.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1584859144,
                        "poseId": 1584859144,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0328.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1591614083,
                        "poseId": 1591614083,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0329.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1596408701,
                        "poseId": 1596408701,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0248.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1597181342,
                        "poseId": 1597181342,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0391.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1597917909,
                        "poseId": 1597917909,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0396.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1599669439,
                        "poseId": 1599669439,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0355.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1600888480,
                        "poseId": 1600888480,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0230.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1612274235,
                        "poseId": 1612274235,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0209.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1617264433,
                        "poseId": 1617264433,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0208.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1650391849,
                        "poseId": 1650391849,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0131.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1651011881,
                        "poseId": 1651011881,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0130.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1655121358,
                        "poseId": 1655121358,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0171.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1657062414,
                        "poseId": 1657062414,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0176.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1658579754,
                        "poseId": 1658579754,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0177.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1659021221,
                        "poseId": 1659021221,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0170.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1660284670,
                        "poseId": 1660284670,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0175.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1660463151,
                        "poseId": 1660463151,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0174.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1670941404,
                        "poseId": 1670941404,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0178.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1671178083,
                        "poseId": 1671178083,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0138.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1673540367,
                        "poseId": 1673540367,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0179.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1678841831,
                        "poseId": 1678841831,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0286.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1679985292,
                        "poseId": 1679985292,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0281.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1680102324,
                        "poseId": 1680102324,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0285.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1683035643,
                        "poseId": 1683035643,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0307.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1683097450,
                        "poseId": 1683097450,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0304.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1684378456,
                        "poseId": 1684378456,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0284.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1690470884,
                        "poseId": 1690470884,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0280.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1694254024,
                        "poseId": 1694254024,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0287.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1695155456,
                        "poseId": 1695155456,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0302.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1697173155,
                        "poseId": 1697173155,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0303.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1700817102,
                        "poseId": 1700817102,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0139.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1703762518,
                        "poseId": 1703762518,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0288.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1707902444,
                        "poseId": 1707902444,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0300.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1709383982,
                        "poseId": 1709383982,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0289.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1711912063,
                        "poseId": 1711912063,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0066.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1714356317,
                        "poseId": 1714356317,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0067.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1720084845,
                        "poseId": 1720084845,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0282.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1723592796,
                        "poseId": 1723592796,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0283.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1736666752,
                        "poseId": 1736666752,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0301.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1739385058,
                        "poseId": 1739385058,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0306.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1740242742,
                        "poseId": 1740242742,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0305.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1754875808,
                        "poseId": 1754875808,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0133.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1755953907,
                        "poseId": 1755953907,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0135.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1758456852,
                        "poseId": 1758456852,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0132.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1758639540,
                        "poseId": 1758639540,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0134.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1799000486,
                        "poseId": 1799000486,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0136.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1814089725,
                        "poseId": 1814089725,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0203.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1817252635,
                        "poseId": 1817252635,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0207.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1819687382,
                        "poseId": 1819687382,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0200.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1820466216,
                        "poseId": 1820466216,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0061.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1828710600,
                        "poseId": 1828710600,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0062.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1837975348,
                        "poseId": 1837975348,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0205.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1840030326,
                        "poseId": 1840030326,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0206.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1843531380,
                        "poseId": 1843531380,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0204.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1854273664,
                        "poseId": 1854273664,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0261.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1856823980,
                        "poseId": 1856823980,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0187.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1867112780,
                        "poseId": 1867112780,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0064.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1867398704,
                        "poseId": 1867398704,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0065.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1868066559,
                        "poseId": 1868066559,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0262.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1869505241,
                        "poseId": 1869505241,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0260.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1876520656,
                        "poseId": 1876520656,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0060.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1880371197,
                        "poseId": 1880371197,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0407.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1883895175,
                        "poseId": 1883895175,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0400.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1885761644,
                        "poseId": 1885761644,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0401.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1886458019,
                        "poseId": 1886458019,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0406.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1915102783,
                        "poseId": 1915102783,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0403.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1915963769,
                        "poseId": 1915963769,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0402.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2057898629,
                        "poseId": 2057898629,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0194.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2059719563,
                        "poseId": 2059719563,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0195.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2060077002,
                        "poseId": 2060077002,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0197.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2061481583,
                        "poseId": 2061481583,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0196.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2082146039,
                        "poseId": 2082146039,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0190.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2084689298,
                        "poseId": 2084689298,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0192.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2086650649,
                        "poseId": 2086650649,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0191.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2087478388,
                        "poseId": 2087478388,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0193.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2100313638,
                        "poseId": 2100313638,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0172.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2102669718,
                        "poseId": 2102669718,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0173.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2112098813,
                        "poseId": 2112098813,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0198.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2115645464,
                        "poseId": 2115645464,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0218.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2131175811,
                        "poseId": 2131175811,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0199.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2131451430,
                        "poseId": 2131451430,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0408.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2142513240,
                        "poseId": 2142513240,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0404.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2146997950,
                        "poseId": 2146997950,
                        "path": "C:/Users/prodis/Videos/capture_mov_lab2/frame_0405.jpg",
                        "intrinsicId": 517260977,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    }
                ],
                "intrinsics": [
                    {
                        "intrinsicId": 517260977,
                        "initialFocalLength": -1.0,
                        "focalLength": 43.45584412271571,
                        "pixelRatio": 1.0,
                        "pixelRatioLocked": true,
                        "scaleLocked": false,
                        "offsetLocked": false,
                        "distortionLocked": false,
                        "type": "pinhole",
                        "distortionType": "radialk3",
                        "width": 2160,
                        "height": 3840,
                        "sensorWidth": 36.0,
                        "sensorHeight": 20.25,
                        "serialNumber": "C:\\Users\\prodis\\Videos\\capture_mov_lab2",
                        "principalPoint": {
                            "x": 0.0,
                            "y": 0.0
                        },
                        "initializationMode": "unknown",
                        "distortionInitializationMode": "none",
                        "distortionParams": [
                            0.0,
                            0.0,
                            0.0
                        ],
                        "undistortionOffset": {
                            "x": 0.0,
                            "y": 0.0
                        },
                        "undistortionParams": [],
                        "locked": false
                    }
                ],
                "sensorDatabase": "${ALICEVISION_SENSOR_DB}",
                "lensCorrectionProfileInfo": "${ALICEVISION_LENS_PROFILE_INFO}",
                "lensCorrectionProfileSearchIgnoreCameraModel": true,
                "defaultFieldOfView": 45.0,
                "groupCameraFallback": "folder",
                "rawColorInterpretation": "LibRawWhiteBalancing",
                "colorProfileDatabase": "${ALICEVISION_COLOR_PROFILE_DB}",
                "errorOnMissingColorProfile": true,
                "viewIdMethod": "metadata",
                "viewIdRegex": ".*?(\\d+)",
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}/cameraInit.sfm"
            }
        },
        "DepthMapFilter_1": {
            "nodeType": "DepthMapFilter",
            "position": [
                1400,
                0
            ],
            "parallelization": {
                "blockSize": 24,
                "size": 306,
                "split": 13
            },
            "uid": "c6ae9907532049ebc2c1f9fcf1d0dbf01a80032e",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{DepthMap_1.input}",
                "depthMapsFolder": "{DepthMap_1.output}",
                "minViewAngle": 2.0,
                "maxViewAngle": 70.0,
                "nNearestCams": 10,
                "minNumOfConsistentCams": 3,
                "minNumOfConsistentCamsWithLowSimilarity": 4,
                "pixToleranceFactor": 2.0,
                "pixSizeBall": 0,
                "pixSizeBallWithLowSimilarity": 0,
                "computeNormalMaps": false,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}",
                "depth": "{nodeCacheFolder}/<VIEW_ID>_depthMap.exr",
                "sim": "{nodeCacheFolder}/<VIEW_ID>_simMap.exr",
                "normal": "{nodeCacheFolder}/<VIEW_ID>_normalMap.exr"
            }
        },
        "DepthMap_1": {
            "nodeType": "DepthMap",
            "position": [
                1200,
                0
            ],
            "parallelization": {
                "blockSize": 12,
                "size": 306,
                "split": 26
            },
            "uid": "d13946698f7206780ecc64a9729d46b4e8a1cec7",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{PrepareDenseScene_1.input}",
                "imagesFolder": "{PrepareDenseScene_1.output}",
                "downscale": 2,
                "minViewAngle": 2.0,
                "maxViewAngle": 70.0,
                "tiling": {
                    "tileBufferWidth": 1024,
                    "tileBufferHeight": 1024,
                    "tilePadding": 64,
                    "autoAdjustSmallImage": true
                },
                "chooseTCamsPerTile": true,
                "maxTCams": 10,
                "sgm": {
                    "sgmScale": 2,
                    "sgmStepXY": 2,
                    "sgmStepZ": -1,
                    "sgmMaxTCamsPerTile": 4,
                    "sgmWSH": 4,
                    "sgmUseSfmSeeds": true,
                    "sgmSeedsRangeInflate": 0.2,
                    "sgmDepthThicknessInflate": 0.0,
                    "sgmMaxSimilarity": 1.0,
                    "sgmGammaC": 5.5,
                    "sgmGammaP": 8.0,
                    "sgmP1": 10.0,
                    "sgmP2Weighting": 100.0,
                    "sgmMaxDepths": 1500,
                    "sgmFilteringAxes": "YX",
                    "sgmDepthListPerTile": true,
                    "sgmUseConsistentScale": false
                },
                "refine": {
                    "refineEnabled": true,
                    "refineScale": 1,
                    "refineStepXY": 1,
                    "refineMaxTCamsPerTile": 4,
                    "refineSubsampling": 10,
                    "refineHalfNbDepths": 15,
                    "refineWSH": 3,
                    "refineSigma": 15.0,
                    "refineGammaC": 15.5,
                    "refineGammaP": 8.0,
                    "refineInterpolateMiddleDepth": false,
                    "refineUseConsistentScale": false
                },
                "colorOptimization": {
                    "colorOptimizationEnabled": true,
                    "colorOptimizationNbIterations": 100
                },
                "customPatchPattern": {
                    "sgmUseCustomPatchPattern": false,
                    "refineUseCustomPatchPattern": false,
                    "customPatchPatternSubparts": [],
                    "customPatchPatternGroupSubpartsPerLevel": false
                },
                "intermediateResults": {
                    "exportIntermediateDepthSimMaps": false,
                    "exportIntermediateNormalMaps": false,
                    "exportIntermediateVolumes": false,
                    "exportIntermediateCrossVolumes": false,
                    "exportIntermediateTopographicCutVolumes": false,
                    "exportIntermediateVolume9pCsv": false,
                    "exportTilePattern": false
                },
                "nbGPUs": 0,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}",
                "depth": "{nodeCacheFolder}/<VIEW_ID>_depthMap.exr",
                "sim": "{nodeCacheFolder}/<VIEW_ID>_simMap.exr",
                "tilePattern": "{nodeCacheFolder}/<VIEW_ID>_tilePattern.obj",
                "depthSgm": "{nodeCacheFolder}/<VIEW_ID>_depthMap_sgm.exr",
                "depthSgmUpscaled": "{nodeCacheFolder}/<VIEW_ID>_depthMap_sgmUpscaled.exr",
                "depthRefined": "{nodeCacheFolder}/<VIEW_ID>_depthMap_refinedFused.exr"
            }
        },
        "FeatureExtraction_1": {
            "nodeType": "FeatureExtraction",
            "position": [
                200,
                0
            ],
            "parallelization": {
                "blockSize": 40,
                "size": 306,
                "split": 8
            },
            "uid": "be1f84dff73d3efe02ea90d48476d7222ff63e60",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{CameraInit_1.output}",
                "masksFolder": "",
                "maskExtension": "png",
                "maskInvert": false,
                "describerTypes": [
                    "dspsift"
                ],
                "describerPreset": "normal",
                "maxNbFeatures": 0,
                "describerQuality": "normal",
                "contrastFiltering": "GridSort",
                "relativePeakThreshold": 0.01,
                "gridFiltering": true,
                "workingColorSpace": "sRGB",
                "forceCpuExtraction": true,
                "maxThreads": 0,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}"
            }
        },
        "FeatureMatching_1": {
            "nodeType": "FeatureMatching",
            "position": [
                600,
                0
            ],
            "parallelization": {
                "blockSize": 20,
                "size": 306,
                "split": 16
            },
            "uid": "b5020286393b9485c334714a1f4b163c1e010e18",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{ImageMatching_1.input}",
                "featuresFolders": "{ImageMatching_1.featuresFolders}",
                "imagePairsList": "{ImageMatching_1.output}",
                "describerTypes": "{FeatureExtraction_1.describerTypes}",
                "photometricMatchingMethod": "ANN_L2",
                "geometricEstimator": "acransac",
                "geometricFilterType": "fundamental_matrix",
                "distanceRatio": 0.8,
                "maxIteration": 50000,
                "geometricError": 0.0,
                "knownPosesGeometricErrorMax": 5.0,
                "minRequired2DMotion": -1.0,
                "maxMatches": 0,
                "savePutativeMatches": false,
                "crossMatching": false,
                "guidedMatching": false,
                "matchFromKnownCameraPoses": false,
                "exportDebugFiles": false,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}"
            }
        },
        "ImageMatching_1": {
            "nodeType": "ImageMatching",
            "position": [
                400,
                0
            ],
            "parallelization": {
                "blockSize": 0,
                "size": 306,
                "split": 1
            },
            "uid": "cb8098bec3d7216008b54b97ad3a59318570acd6",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{FeatureExtraction_1.input}",
                "featuresFolders": [
                    "{FeatureExtraction_1.output}"
                ],
                "method": "SequentialAndVocabularyTree",
                "tree": "${ALICEVISION_VOCTREE}",
                "weights": "",
                "minNbImages": 200,
                "maxDescriptors": 500,
                "nbMatches": 40,
                "nbNeighbors": 5,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}/imageMatches.txt"
            }
        },
        "MeshFiltering_1": {
            "nodeType": "MeshFiltering",
            "position": [
                1800,
                0
            ],
            "parallelization": {
                "blockSize": 0,
                "size": 1,
                "split": 1
            },
            "uid": "055e34e16f32314df008c09697da9ecb8af5febd",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "inputMesh": "{Meshing_1.outputMesh}",
                "outputMeshFileType": "obj",
                "keepLargestMeshOnly": false,
                "smoothingSubset": "all",
                "smoothingBoundariesNeighbours": 0,
                "smoothingIterations": 5,
                "smoothingLambda": 1.0,
                "filteringSubset": "all",
                "filteringIterations": 1,
                "filterLargeTrianglesFactor": 60.0,
                "filterTrianglesRatio": 0.0,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "outputMesh": "{nodeCacheFolder}/mesh.{outputMeshFileTypeValue}"
            }
        },
        "Meshing_1": {
            "nodeType": "Meshing",
            "position": [
                1600,
                0
            ],
            "parallelization": {
                "blockSize": 0,
                "size": 1,
                "split": 1
            },
            "uid": "8b0bafb4468109c3f48eb7e2cdf99179258f2634",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{DepthMapFilter_1.input}",
                "depthMapsFolder": "{DepthMapFilter_1.output}",
                "outputMeshFileType": "obj",
                "useBoundingBox": false,
                "boundingBox": {
                    "bboxTranslation": {
                        "x": 0.0,
                        "y": 0.0,
                        "z": 0.0
                    },
                    "bboxRotation": {
                        "x": 0.0,
                        "y": 0.0,
                        "z": 0.0
                    },
                    "bboxScale": {
                        "x": 1.0,
                        "y": 1.0,
                        "z": 1.0
                    }
                },
                "estimateSpaceFromSfM": true,
                "estimateSpaceMinObservations": 3,
                "estimateSpaceMinObservationAngle": 10.0,
                "maxInputPoints": 50000000,
                "maxPoints": 5000000,
                "maxPointsPerVoxel": 1000000,
                "minStep": 2,
                "partitioning": "singleBlock",
                "repartition": "multiResolution",
                "angleFactor": 15.0,
                "simFactor": 15.0,
                "minVis": 2,
                "pixSizeMarginInitCoef": 2.0,
                "pixSizeMarginFinalCoef": 4.0,
                "voteMarginFactor": 4.0,
                "contributeMarginFactor": 2.0,
                "simGaussianSizeInit": 10.0,
                "simGaussianSize": 10.0,
                "minAngleThreshold": 1.0,
                "refineFuse": true,
                "helperPointsGridSize": 10,
                "densify": false,
                "densifyNbFront": 1,
                "densifyNbBack": 1,
                "densifyScale": 20.0,
                "nPixelSizeBehind": 4.0,
                "fullWeight": 1.0,
                "voteFilteringForWeaklySupportedSurfaces": true,
                "addLandmarksToTheDensePointCloud": false,
                "invertTetrahedronBasedOnNeighborsNbIterations": 10,
                "minSolidAngleRatio": 0.2,
                "nbSolidAngleFilteringIterations": 2,
                "colorizeOutput": false,
                "addMaskHelperPoints": false,
                "maskHelperPointsWeight": 1.0,
                "maskBorderSize": 4,
                "maxNbConnectedHelperPoints": 50,
                "saveRawDensePointCloud": false,
                "exportDebugTetrahedralization": false,
                "seed": 0,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "outputMesh": "{nodeCacheFolder}/mesh.{outputMeshFileTypeValue}",
                "output": "{nodeCacheFolder}/densePointCloud.abc"
            }
        },
        "PrepareDenseScene_1": {
            "nodeType": "PrepareDenseScene",
            "position": [
                1000,
                0
            ],
            "parallelization": {
                "blockSize": 40,
                "size": 306,
                "split": 8
            },
            "uid": "fecb350b6579338335f7017fa50284d92893cece",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{StructureFromMotion_1.output}",
                "imagesFolders": [],
                "masksFolders": [],
                "maskExtension": "png",
                "outputFileType": "exr",
                "saveMetadata": true,
                "saveMatricesTxtFiles": false,
                "evCorrection": false,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}",
                "undistorted": "{nodeCacheFolder}/<VIEW_ID>.{outputFileTypeValue}"
            }
        },
        "StructureFromMotion_1": {
            "nodeType": "StructureFromMotion",
            "position": [
                800,
                0
            ],
            "parallelization": {
                "blockSize": 0,
                "size": 306,
                "split": 1
            },
            "uid": "0edaff890c22505dfd2b766b82794cbaac0b7ad1",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{FeatureMatching_1.input}",
                "featuresFolders": "{FeatureMatching_1.featuresFolders}",
                "matchesFolders": [
                    "{FeatureMatching_1.output}"
                ],
                "describerTypes": "{FeatureMatching_1.describerTypes}",
                "localizerEstimator": "acransac",
                "observationConstraint": "Scale",
                "localizerEstimatorMaxIterations": 50000,
                "localizerEstimatorError": 0.0,
                "lockScenePreviouslyReconstructed": false,
                "useLocalBA": true,
                "localBAGraphDistance": 1,
                "nbFirstUnstableCameras": 30,
                "maxImagesPerGroup": 30,
                "bundleAdjustmentMaxOutliers": 50,
                "maxNumberOfMatches": 0,
                "minNumberOfMatches": 0,
                "minInputTrackLength": 2,
                "minNumberOfObservationsForTriangulation": 2,
                "minAngleForTriangulation": 3.0,
                "minAngleForLandmark": 2.0,
                "maxReprojectionError": 4.0,
                "minAngleInitialPair": 5.0,
                "maxAngleInitialPair": 40.0,
                "useOnlyMatchesFromInputFolder": false,
                "useRigConstraint": true,
                "rigMinNbCamerasForCalibration": 20,
                "lockAllIntrinsics": false,
                "minNbCamerasToRefinePrincipalPoint": 3,
                "filterTrackForks": false,
                "computeStructureColor": true,
                "useAutoTransform": true,
                "initialPairA": "",
                "initialPairB": "",
                "interFileExtension": ".abc",
                "logIntermediateSteps": false,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}/sfm.abc",
                "outputViewsAndPoses": "{nodeCacheFolder}/cameras.sfm",
                "extraInfoFolder": "{nodeCacheFolder}"
            }
        },
        "Texturing_1": {
            "nodeType": "Texturing",
            "position": [
                2000,
                0
            ],
            "parallelization": {
                "blockSize": 0,
                "size": 1,
                "split": 1
            },
            "uid": "6a55ab3d845336e7d41cb8c6c06bb01ec54d6155",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "input": "{Meshing_1.output}",
                "imagesFolder": "{DepthMap_1.imagesFolder}",
                "normalsFolder": "",
                "inputMesh": "{MeshFiltering_1.outputMesh}",
                "inputRefMesh": "",
                "textureSide": 8192,
                "downscale": 2,
                "outputMeshFileType": "obj",
                "colorMapping": {
                    "enable": true,
                    "colorMappingFileType": "exr"
                },
                "bumpMapping": {
                    "enable": true,
                    "bumpType": "Normal",
                    "normalFileType": "exr",
                    "heightFileType": "exr"
                },
                "displacementMapping": {
                    "enable": true,
                    "displacementMappingFileType": "exr"
                },
                "unwrapMethod": "Basic",
                "useUDIM": true,
                "fillHoles": false,
                "padding": 5,
                "multiBandDownscale": 4,
                "multiBandNbContrib": {
                    "high": 1,
                    "midHigh": 5,
                    "midLow": 10,
                    "low": 0
                },
                "useScore": true,
                "bestScoreThreshold": 0.1,
                "angleHardThreshold": 90.0,
                "workingColorSpace": "sRGB",
                "outputColorSpace": "AUTO",
                "correctEV": true,
                "forceVisibleByAllVertices": false,
                "flipNormals": false,
                "visibilityRemappingMethod": "PullPush",
                "subdivisionTargetRatio": 0.8,
                "verboseLevel": "info"
            },
            "internalInputs": {
                "invalidation": "",
                "comment": "",
                "label": "",
                "color": ""
            },
            "outputs": {
                "output": "{nodeCacheFolder}",
                "outputMesh": "{nodeCacheFolder}/texturedMesh.{outputMeshFileTypeValue}",
                "outputMaterial": "{nodeCacheFolder}/texturedMesh.mtl",
                "outputTextures": "{nodeCacheFolder}/texture_*.exr"
            }
        }
    }
}
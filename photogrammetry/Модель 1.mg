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
                "size": 552,
                "split": 1
            },
            "uid": "cf5bc7fd64e4a3b70c17d960f501c893a1f4a7c1",
            "internalFolder": "{cache}/{nodeType}/{uid}",
            "inputs": {
                "viewpoints": [
                    {
                        "viewId": 7868598,
                        "poseId": 7868598,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0763.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 8212911,
                        "poseId": 8212911,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0328.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 8384454,
                        "poseId": 8384454,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0049.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 17066904,
                        "poseId": 17066904,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0126.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 21789246,
                        "poseId": 21789246,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0327.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 26736197,
                        "poseId": 26736197,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0124.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 30979541,
                        "poseId": 30979541,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0048.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 31182649,
                        "poseId": 31182649,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0122.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 31530957,
                        "poseId": 31530957,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0123.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 32303229,
                        "poseId": 32303229,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0120.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 32962473,
                        "poseId": 32962473,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0125.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 34124757,
                        "poseId": 34124757,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0305.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 34180715,
                        "poseId": 34180715,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0097.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 35506921,
                        "poseId": 35506921,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0096.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 36078466,
                        "poseId": 36078466,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0093.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 36342459,
                        "poseId": 36342459,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0307.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 37740857,
                        "poseId": 37740857,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0306.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 38955094,
                        "poseId": 38955094,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0127.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 39180913,
                        "poseId": 39180913,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0304.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 39320053,
                        "poseId": 39320053,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0094.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 39539591,
                        "poseId": 39539591,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0301.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 41476029,
                        "poseId": 41476029,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0095.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 42323751,
                        "poseId": 42323751,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0300.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 44224904,
                        "poseId": 44224904,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0303.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 47121728,
                        "poseId": 47121728,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0302.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 47840735,
                        "poseId": 47840735,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0092.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 55065484,
                        "poseId": 55065484,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0091.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 59021975,
                        "poseId": 59021975,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0458.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 59612223,
                        "poseId": 59612223,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0459.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 66072732,
                        "poseId": 66072732,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0098.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 67287149,
                        "poseId": 67287149,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0376.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 67765592,
                        "poseId": 67765592,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0071.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 68868118,
                        "poseId": 68868118,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0079.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 69039956,
                        "poseId": 69039956,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0078.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 70636682,
                        "poseId": 70636682,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0378.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 74564996,
                        "poseId": 74564996,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0379.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 77199474,
                        "poseId": 77199474,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0118.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 79465571,
                        "poseId": 79465571,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0375.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 80655859,
                        "poseId": 80655859,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0374.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 81352443,
                        "poseId": 81352443,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0377.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 86474050,
                        "poseId": 86474050,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0072.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 88123842,
                        "poseId": 88123842,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0112.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 88990577,
                        "poseId": 88990577,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0111.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 89211957,
                        "poseId": 89211957,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0110.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 90006615,
                        "poseId": 90006615,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0117.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 90189488,
                        "poseId": 90189488,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0073.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 91686172,
                        "poseId": 91686172,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0309.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 93605746,
                        "poseId": 93605746,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0308.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 94721886,
                        "poseId": 94721886,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0113.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 96291325,
                        "poseId": 96291325,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0074.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 97476163,
                        "poseId": 97476163,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0114.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 97895265,
                        "poseId": 97895265,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0077.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 98388879,
                        "poseId": 98388879,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0290.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 98563417,
                        "poseId": 98563417,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0075.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 99279433,
                        "poseId": 99279433,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0070.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 100254517,
                        "poseId": 100254517,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0116.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 100357693,
                        "poseId": 100357693,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0076.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 102244715,
                        "poseId": 102244715,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0115.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 112203507,
                        "poseId": 112203507,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0179.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 116448110,
                        "poseId": 116448110,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0178.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 120218207,
                        "poseId": 120218207,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0149.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 135424496,
                        "poseId": 135424496,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0001.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 143126016,
                        "poseId": 143126016,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0292.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 143182815,
                        "poseId": 143182815,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0291.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 145144522,
                        "poseId": 145144522,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0293.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 149472625,
                        "poseId": 149472625,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0696.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 150159373,
                        "poseId": 150159373,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0697.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 156580360,
                        "poseId": 156580360,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0008.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 158830726,
                        "poseId": 158830726,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0009.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 159587029,
                        "poseId": 159587029,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0004.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 161525176,
                        "poseId": 161525176,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0005.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 164475565,
                        "poseId": 164475565,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0007.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 168184458,
                        "poseId": 168184458,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0698.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 171570271,
                        "poseId": 171570271,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0699.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 174690040,
                        "poseId": 174690040,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0003.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 176042386,
                        "poseId": 176042386,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0002.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 181565737,
                        "poseId": 181565737,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0284.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 182776358,
                        "poseId": 182776358,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0288.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 183925440,
                        "poseId": 183925440,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0289.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 185396166,
                        "poseId": 185396166,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0695.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 188903349,
                        "poseId": 188903349,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0691.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 191115005,
                        "poseId": 191115005,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0690.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 192069328,
                        "poseId": 192069328,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0294.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 199425712,
                        "poseId": 199425712,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0282.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 203190625,
                        "poseId": 203190625,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0723.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 206160401,
                        "poseId": 206160401,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0725.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 241855486,
                        "poseId": 241855486,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0672.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 244036235,
                        "poseId": 244036235,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0128.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 248030409,
                        "poseId": 248030409,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0121.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 264027694,
                        "poseId": 264027694,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0670.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 265866451,
                        "poseId": 265866451,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0129.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 288957269,
                        "poseId": 288957269,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0550.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 303748266,
                        "poseId": 303748266,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0465.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 319319553,
                        "poseId": 319319553,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0062.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 319787136,
                        "poseId": 319787136,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0063.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 320195345,
                        "poseId": 320195345,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0610.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 320212161,
                        "poseId": 320212161,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0061.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 322626176,
                        "poseId": 322626176,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0065.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 323493447,
                        "poseId": 323493447,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0069.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 324297287,
                        "poseId": 324297287,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0068.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 329906706,
                        "poseId": 329906706,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0613.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 330666432,
                        "poseId": 330666432,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0464.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 331924680,
                        "poseId": 331924680,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0466.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 332016580,
                        "poseId": 332016580,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0612.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 333455498,
                        "poseId": 333455498,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0066.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 334609276,
                        "poseId": 334609276,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0067.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 334866204,
                        "poseId": 334866204,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0611.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 335615535,
                        "poseId": 335615535,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0153.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 336479854,
                        "poseId": 336479854,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0152.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 336482596,
                        "poseId": 336482596,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0367.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 336700311,
                        "poseId": 336700311,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0157.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 336992818,
                        "poseId": 336992818,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0283.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 337506094,
                        "poseId": 337506094,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0365.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 337919022,
                        "poseId": 337919022,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0366.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 338055665,
                        "poseId": 338055665,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0280.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 338669465,
                        "poseId": 338669465,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0287.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 338829890,
                        "poseId": 338829890,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0364.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 339220095,
                        "poseId": 339220095,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0154.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 339702151,
                        "poseId": 339702151,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0155.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 340409033,
                        "poseId": 340409033,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0369.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 341426209,
                        "poseId": 341426209,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0281.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 342872347,
                        "poseId": 342872347,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0368.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 343078079,
                        "poseId": 343078079,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0156.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 344511065,
                        "poseId": 344511065,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0286.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 344819336,
                        "poseId": 344819336,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0158.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 345434281,
                        "poseId": 345434281,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0285.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 346086530,
                        "poseId": 346086530,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0159.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 347121952,
                        "poseId": 347121952,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0694.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 348242538,
                        "poseId": 348242538,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0064.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 363081474,
                        "poseId": 363081474,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0150.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 365165899,
                        "poseId": 365165899,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0506.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 365460003,
                        "poseId": 365460003,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0060.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 365629512,
                        "poseId": 365629512,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0151.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 365692703,
                        "poseId": 365692703,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0507.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 367830838,
                        "poseId": 367830838,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0743.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 370859072,
                        "poseId": 370859072,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0742.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 374661573,
                        "poseId": 374661573,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0740.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 376870193,
                        "poseId": 376870193,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0741.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 378171505,
                        "poseId": 378171505,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0745.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 379553715,
                        "poseId": 379553715,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0552.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 379677309,
                        "poseId": 379677309,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0744.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 379733041,
                        "poseId": 379733041,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0551.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 382988518,
                        "poseId": 382988518,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0508.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 385762669,
                        "poseId": 385762669,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0509.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 459722851,
                        "poseId": 459722851,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0264.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 461111697,
                        "poseId": 461111697,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0265.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 467429858,
                        "poseId": 467429858,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0363.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 479180690,
                        "poseId": 479180690,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0090.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 488978009,
                        "poseId": 488978009,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0460.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 489574553,
                        "poseId": 489574553,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0467.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 490629121,
                        "poseId": 490629121,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0462.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 492318765,
                        "poseId": 492318765,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0461.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 493972685,
                        "poseId": 493972685,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0463.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 503764116,
                        "poseId": 503764116,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0326.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 513570952,
                        "poseId": 513570952,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0762.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 517573051,
                        "poseId": 517573051,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0329.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 525560785,
                        "poseId": 525560785,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0765.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 527934481,
                        "poseId": 527934481,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0764.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 542218772,
                        "poseId": 542218772,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0477.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 546222692,
                        "poseId": 546222692,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0221.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 552109762,
                        "poseId": 552109762,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0220.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 570867918,
                        "poseId": 570867918,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0015.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 571709120,
                        "poseId": 571709120,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0175.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 574828115,
                        "poseId": 574828115,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0177.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 574915775,
                        "poseId": 574915775,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0176.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 575550633,
                        "poseId": 575550633,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0016.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 578890371,
                        "poseId": 578890371,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0478.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 579072082,
                        "poseId": 579072082,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0174.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 580434667,
                        "poseId": 580434667,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0170.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 583178665,
                        "poseId": 583178665,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0479.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 585378559,
                        "poseId": 585378559,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0171.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 604059200,
                        "poseId": 604059200,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0317.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 605265334,
                        "poseId": 605265334,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0311.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 605321934,
                        "poseId": 605321934,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0310.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 609604756,
                        "poseId": 609604756,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0442.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 614303422,
                        "poseId": 614303422,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0011.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 618155543,
                        "poseId": 618155543,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0315.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 619007622,
                        "poseId": 619007622,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0316.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 620366109,
                        "poseId": 620366109,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0314.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 623367256,
                        "poseId": 623367256,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0318.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 627415430,
                        "poseId": 627415430,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0313.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 636612535,
                        "poseId": 636612535,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0319.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 639071001,
                        "poseId": 639071001,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0388.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 640842557,
                        "poseId": 640842557,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0389.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 646016352,
                        "poseId": 646016352,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0312.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 646437441,
                        "poseId": 646437441,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0222.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 654988873,
                        "poseId": 654988873,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0227.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 655305533,
                        "poseId": 655305533,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0226.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 656570730,
                        "poseId": 656570730,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0229.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 659055321,
                        "poseId": 659055321,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0225.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 660265029,
                        "poseId": 660265029,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0223.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 662000505,
                        "poseId": 662000505,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0224.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 671013172,
                        "poseId": 671013172,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0228.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 728895774,
                        "poseId": 728895774,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0405.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 732421322,
                        "poseId": 732421322,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0260.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 733257162,
                        "poseId": 733257162,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0263.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 735358460,
                        "poseId": 735358460,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0262.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 739187679,
                        "poseId": 739187679,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0403.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 739625394,
                        "poseId": 739625394,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0519.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 740452608,
                        "poseId": 740452608,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0515.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 741090215,
                        "poseId": 741090215,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0402.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 744758113,
                        "poseId": 744758113,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0516.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 746647665,
                        "poseId": 746647665,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0517.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 749002056,
                        "poseId": 749002056,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0404.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 751277519,
                        "poseId": 751277519,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0172.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 751505734,
                        "poseId": 751505734,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0510.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 752236422,
                        "poseId": 752236422,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0401.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 752405888,
                        "poseId": 752405888,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0513.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 753259280,
                        "poseId": 753259280,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0406.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 753604392,
                        "poseId": 753604392,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0511.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 754662342,
                        "poseId": 754662342,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0514.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 754677863,
                        "poseId": 754677863,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0400.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 756410539,
                        "poseId": 756410539,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0173.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 759860274,
                        "poseId": 759860274,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0407.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 762067332,
                        "poseId": 762067332,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0267.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 767126772,
                        "poseId": 767126772,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0518.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 789317834,
                        "poseId": 789317834,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0512.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 835419507,
                        "poseId": 835419507,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0119.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 840237954,
                        "poseId": 840237954,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0209.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 842261126,
                        "poseId": 842261126,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0372.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 844008810,
                        "poseId": 844008810,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0373.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 845024442,
                        "poseId": 845024442,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0029.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 845208726,
                        "poseId": 845208726,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0339.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 850142564,
                        "poseId": 850142564,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0030.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 853462411,
                        "poseId": 853462411,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0371.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 855064615,
                        "poseId": 855064615,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0370.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 856249411,
                        "poseId": 856249411,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0333.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 857301641,
                        "poseId": 857301641,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0034.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 857537919,
                        "poseId": 857537919,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0027.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 858097014,
                        "poseId": 858097014,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0332.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 858950815,
                        "poseId": 858950815,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0035.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 860875184,
                        "poseId": 860875184,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0331.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 861438463,
                        "poseId": 861438463,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0337.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 861828615,
                        "poseId": 861828615,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0336.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 862980503,
                        "poseId": 862980503,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0020.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 863301802,
                        "poseId": 863301802,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0330.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 864486236,
                        "poseId": 864486236,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0338.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 866672903,
                        "poseId": 866672903,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0024.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 866833339,
                        "poseId": 866833339,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0335.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 868766219,
                        "poseId": 868766219,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0334.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 869554077,
                        "poseId": 869554077,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0036.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 872332711,
                        "poseId": 872332711,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0614.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 881226005,
                        "poseId": 881226005,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0348.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 882995317,
                        "poseId": 882995317,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0349.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 884508466,
                        "poseId": 884508466,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0022.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 898003111,
                        "poseId": 898003111,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0340.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 899686875,
                        "poseId": 899686875,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0341.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 934837029,
                        "poseId": 934837029,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0667.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 935327364,
                        "poseId": 935327364,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0661.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 937334988,
                        "poseId": 937334988,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0660.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 948701507,
                        "poseId": 948701507,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0784.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 950131014,
                        "poseId": 950131014,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0783.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 969668749,
                        "poseId": 969668749,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0787.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 974436868,
                        "poseId": 974436868,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0399.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 975265866,
                        "poseId": 975265866,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0398.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 978448162,
                        "poseId": 978448162,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0039.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 989589080,
                        "poseId": 989589080,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0392.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 990667538,
                        "poseId": 990667538,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0393.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 991644629,
                        "poseId": 991644629,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0396.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 996557325,
                        "poseId": 996557325,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0391.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 996882096,
                        "poseId": 996882096,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0390.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1019605664,
                        "poseId": 1019605664,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0590.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1032876297,
                        "poseId": 1032876297,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0394.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1033615641,
                        "poseId": 1033615641,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0037.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1035661681,
                        "poseId": 1035661681,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0397.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1035696198,
                        "poseId": 1035696198,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0038.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1036017063,
                        "poseId": 1036017063,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0342.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1036201831,
                        "poseId": 1036201831,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0345.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1036707739,
                        "poseId": 1036707739,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0344.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1036826773,
                        "poseId": 1036826773,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0395.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1037837935,
                        "poseId": 1037837935,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0343.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1043280014,
                        "poseId": 1043280014,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0347.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1046378334,
                        "poseId": 1046378334,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0059.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1046732724,
                        "poseId": 1046732724,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0058.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1047312996,
                        "poseId": 1047312996,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0346.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1071394172,
                        "poseId": 1071394172,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0738.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1098150870,
                        "poseId": 1098150870,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0248.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1102303456,
                        "poseId": 1102303456,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0200.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1105058674,
                        "poseId": 1105058674,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0201.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1108293420,
                        "poseId": 1108293420,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0249.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1112993467,
                        "poseId": 1112993467,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0190.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1113114432,
                        "poseId": 1113114432,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0240.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1114559822,
                        "poseId": 1114559822,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0241.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1124507732,
                        "poseId": 1124507732,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0195.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1124977300,
                        "poseId": 1124977300,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0196.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1125371666,
                        "poseId": 1125371666,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0194.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1127737422,
                        "poseId": 1127737422,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0242.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1129822758,
                        "poseId": 1129822758,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0198.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1130451789,
                        "poseId": 1130451789,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0197.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1133019671,
                        "poseId": 1133019671,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0191.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1138878821,
                        "poseId": 1138878821,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0246.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1139084095,
                        "poseId": 1139084095,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0193.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1139433754,
                        "poseId": 1139433754,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0243.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1140666876,
                        "poseId": 1140666876,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0245.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1140720474,
                        "poseId": 1140720474,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0244.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1140786253,
                        "poseId": 1140786253,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0192.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1144891782,
                        "poseId": 1144891782,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0806.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1148133676,
                        "poseId": 1148133676,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0490.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1148250392,
                        "poseId": 1148250392,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0805.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1148435298,
                        "poseId": 1148435298,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0802.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1157152665,
                        "poseId": 1157152665,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0809.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1170015264,
                        "poseId": 1170015264,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0803.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1170463787,
                        "poseId": 1170463787,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0800.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1192197309,
                        "poseId": 1192197309,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0658.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1194509302,
                        "poseId": 1194509302,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0576.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1195825697,
                        "poseId": 1195825697,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0686.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1196427776,
                        "poseId": 1196427776,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0655.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1198529668,
                        "poseId": 1198529668,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0683.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1199348456,
                        "poseId": 1199348456,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0575.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1200570308,
                        "poseId": 1200570308,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0653.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1205509958,
                        "poseId": 1205509958,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0652.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1217651783,
                        "poseId": 1217651783,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0608.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1222282295,
                        "poseId": 1222282295,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0609.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1225262296,
                        "poseId": 1225262296,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0641.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1225671344,
                        "poseId": 1225671344,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0605.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1226278728,
                        "poseId": 1226278728,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0647.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1227602425,
                        "poseId": 1227602425,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0642.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1230169524,
                        "poseId": 1230169524,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0606.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1231315750,
                        "poseId": 1231315750,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0604.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1232381516,
                        "poseId": 1232381516,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0607.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1233490278,
                        "poseId": 1233490278,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0644.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1235661088,
                        "poseId": 1235661088,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0645.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1256175108,
                        "poseId": 1256175108,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0136.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1260215799,
                        "poseId": 1260215799,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0602.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1262366142,
                        "poseId": 1262366142,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0603.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1272655245,
                        "poseId": 1272655245,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0601.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1273951493,
                        "poseId": 1273951493,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0600.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1277189090,
                        "poseId": 1277189090,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0428.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1311311138,
                        "poseId": 1311311138,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0202.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1319510605,
                        "poseId": 1319510605,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0208.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1333451785,
                        "poseId": 1333451785,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0205.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1335080240,
                        "poseId": 1335080240,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0207.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1335606623,
                        "poseId": 1335606623,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0206.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1349248113,
                        "poseId": 1349248113,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0433.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1379650405,
                        "poseId": 1379650405,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0794.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1381997201,
                        "poseId": 1381997201,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0795.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1391762409,
                        "poseId": 1391762409,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0793.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1412408040,
                        "poseId": 1412408040,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0811.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1412670292,
                        "poseId": 1412670292,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0188.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1415442310,
                        "poseId": 1415442310,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0810.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1416495071,
                        "poseId": 1416495071,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0598.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1418802598,
                        "poseId": 1418802598,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0321.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1418882366,
                        "poseId": 1418882366,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0322.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1431695067,
                        "poseId": 1431695067,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0816.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1441375575,
                        "poseId": 1441375575,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0815.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1442506592,
                        "poseId": 1442506592,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0813.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1443002323,
                        "poseId": 1443002323,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0187.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1443610655,
                        "poseId": 1443610655,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0431.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1443689237,
                        "poseId": 1443689237,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0432.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1444944483,
                        "poseId": 1444944483,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0430.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1448159830,
                        "poseId": 1448159830,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0181.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1448318556,
                        "poseId": 1448318556,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0434.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1449458088,
                        "poseId": 1449458088,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0183.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1449495046,
                        "poseId": 1449495046,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0182.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1459847883,
                        "poseId": 1459847883,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0216.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1460266061,
                        "poseId": 1460266061,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0324.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1463261890,
                        "poseId": 1463261890,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0180.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1463925847,
                        "poseId": 1463925847,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0217.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1464407288,
                        "poseId": 1464407288,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0323.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1467299531,
                        "poseId": 1467299531,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0320.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1467346140,
                        "poseId": 1467346140,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0189.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1468188648,
                        "poseId": 1468188648,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0184.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1471973289,
                        "poseId": 1471973289,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0185.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1472365551,
                        "poseId": 1472365551,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0186.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1472618459,
                        "poseId": 1472618459,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0163.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1472873636,
                        "poseId": 1472873636,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0214.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1473305671,
                        "poseId": 1473305671,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0162.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1473931610,
                        "poseId": 1473931610,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0160.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1474652795,
                        "poseId": 1474652795,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0215.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1474693303,
                        "poseId": 1474693303,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0325.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1474771628,
                        "poseId": 1474771628,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0161.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1476972332,
                        "poseId": 1476972332,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0766.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1477846002,
                        "poseId": 1477846002,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0767.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1477935038,
                        "poseId": 1477935038,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0166.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1478274385,
                        "poseId": 1478274385,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0353.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1480484261,
                        "poseId": 1480484261,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0350.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1481157173,
                        "poseId": 1481157173,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0355.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1481870414,
                        "poseId": 1481870414,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0357.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1484614069,
                        "poseId": 1484614069,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0352.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1484871573,
                        "poseId": 1484871573,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0769.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1490587562,
                        "poseId": 1490587562,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0104.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1492260785,
                        "poseId": 1492260785,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0351.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1493429348,
                        "poseId": 1493429348,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0219.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1494458166,
                        "poseId": 1494458166,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0501.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1495606654,
                        "poseId": 1495606654,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0502.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1499569900,
                        "poseId": 1499569900,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0503.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1504196359,
                        "poseId": 1504196359,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0505.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1505060930,
                        "poseId": 1505060930,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0500.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1514567936,
                        "poseId": 1514567936,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0210.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1516540798,
                        "poseId": 1516540798,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0211.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1516890100,
                        "poseId": 1516890100,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0212.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1517474140,
                        "poseId": 1517474140,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0167.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1517737910,
                        "poseId": 1517737910,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0213.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1519476194,
                        "poseId": 1519476194,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0164.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1521591541,
                        "poseId": 1521591541,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0168.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1524411277,
                        "poseId": 1524411277,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0169.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1529875554,
                        "poseId": 1529875554,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0218.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1531036849,
                        "poseId": 1531036849,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0487.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1532764579,
                        "poseId": 1532764579,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0486.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1532772487,
                        "poseId": 1532772487,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0499.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1533747626,
                        "poseId": 1533747626,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0485.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1533959091,
                        "poseId": 1533959091,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0498.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1534051518,
                        "poseId": 1534051518,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0484.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1538143660,
                        "poseId": 1538143660,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0354.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1538333719,
                        "poseId": 1538333719,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0768.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1538412764,
                        "poseId": 1538412764,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0356.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1544726299,
                        "poseId": 1544726299,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0791.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1546997149,
                        "poseId": 1546997149,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0052.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1553177646,
                        "poseId": 1553177646,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0054.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1555380134,
                        "poseId": 1555380134,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0057.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1557111400,
                        "poseId": 1557111400,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0050.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1558389626,
                        "poseId": 1558389626,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0051.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1558462546,
                        "poseId": 1558462546,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0056.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1559037495,
                        "poseId": 1559037495,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0053.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1559520103,
                        "poseId": 1559520103,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0417.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1565902044,
                        "poseId": 1565902044,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0055.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1571263988,
                        "poseId": 1571263988,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0792.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1585703839,
                        "poseId": 1585703839,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0139.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1591816983,
                        "poseId": 1591816983,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0138.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1594724170,
                        "poseId": 1594724170,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0106.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1595890218,
                        "poseId": 1595890218,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0105.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1595922102,
                        "poseId": 1595922102,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0137.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1596412980,
                        "poseId": 1596412980,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0107.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1597662956,
                        "poseId": 1597662956,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0134.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1598545673,
                        "poseId": 1598545673,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0108.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1598978577,
                        "poseId": 1598978577,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0135.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1599976483,
                        "poseId": 1599976483,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0109.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1602484813,
                        "poseId": 1602484813,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0130.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1604595377,
                        "poseId": 1604595377,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0131.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1607080045,
                        "poseId": 1607080045,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0133.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1607924097,
                        "poseId": 1607924097,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0132.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1608684917,
                        "poseId": 1608684917,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0419.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1609246137,
                        "poseId": 1609246137,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0418.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1630394779,
                        "poseId": 1630394779,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0087.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1632279867,
                        "poseId": 1632279867,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0086.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1633799992,
                        "poseId": 1633799992,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0089.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1634510974,
                        "poseId": 1634510974,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0088.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1641615239,
                        "poseId": 1641615239,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0085.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1643181875,
                        "poseId": 1643181875,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0084.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1644437601,
                        "poseId": 1644437601,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0412.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1650649929,
                        "poseId": 1650649929,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0413.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1651368201,
                        "poseId": 1651368201,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0411.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1670554330,
                        "poseId": 1670554330,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0081.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1671669135,
                        "poseId": 1671669135,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0083.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1672009876,
                        "poseId": 1672009876,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0080.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1673698831,
                        "poseId": 1673698831,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0082.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1676805750,
                        "poseId": 1676805750,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0735.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1677188756,
                        "poseId": 1677188756,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0734.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1683360109,
                        "poseId": 1683360109,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0504.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1705947112,
                        "poseId": 1705947112,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0254.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1706095773,
                        "poseId": 1706095773,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0257.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1706605145,
                        "poseId": 1706605145,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0416.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1708697830,
                        "poseId": 1708697830,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0415.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1709410720,
                        "poseId": 1709410720,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0414.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1715584384,
                        "poseId": 1715584384,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0255.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1715801645,
                        "poseId": 1715801645,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0256.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1721354414,
                        "poseId": 1721354414,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0584.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1726642056,
                        "poseId": 1726642056,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0585.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1750282703,
                        "poseId": 1750282703,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0475.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1750823354,
                        "poseId": 1750823354,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0474.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1757203428,
                        "poseId": 1757203428,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0473.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1758187642,
                        "poseId": 1758187642,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0236.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1759400760,
                        "poseId": 1759400760,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0237.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1761736422,
                        "poseId": 1761736422,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0232.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1763299260,
                        "poseId": 1763299260,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0235.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1763821682,
                        "poseId": 1763821682,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0580.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1764182004,
                        "poseId": 1764182004,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0587.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1765735874,
                        "poseId": 1765735874,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0234.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1766209265,
                        "poseId": 1766209265,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0233.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1769384351,
                        "poseId": 1769384351,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0582.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1771117529,
                        "poseId": 1771117529,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0231.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1772435969,
                        "poseId": 1772435969,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0230.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1773229452,
                        "poseId": 1773229452,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0770.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1773448690,
                        "poseId": 1773448690,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0771.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1779060194,
                        "poseId": 1779060194,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0597.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1781021246,
                        "poseId": 1781021246,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0596.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1781841138,
                        "poseId": 1781841138,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0145.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1782999704,
                        "poseId": 1782999704,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0146.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1783692784,
                        "poseId": 1783692784,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0144.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1784687158,
                        "poseId": 1784687158,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0147.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1785388296,
                        "poseId": 1785388296,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0358.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1786570408,
                        "poseId": 1786570408,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0359.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1786733491,
                        "poseId": 1786733491,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0599.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1789911301,
                        "poseId": 1789911301,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0591.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1792361842,
                        "poseId": 1792361842,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0595.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1812680527,
                        "poseId": 1812680527,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0476.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1823885416,
                        "poseId": 1823885416,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0140.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1824897775,
                        "poseId": 1824897775,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0259.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1827076783,
                        "poseId": 1827076783,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0143.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1827279508,
                        "poseId": 1827279508,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0258.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1827407515,
                        "poseId": 1827407515,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0142.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1828171211,
                        "poseId": 1828171211,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0141.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1841143593,
                        "poseId": 1841143593,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0148.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1846105241,
                        "poseId": 1846105241,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0295.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1848330539,
                        "poseId": 1848330539,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0296.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1855078794,
                        "poseId": 1855078794,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0299.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1860047271,
                        "poseId": 1860047271,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0297.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1861251030,
                        "poseId": 1861251030,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0298.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1889052918,
                        "poseId": 1889052918,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0521.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1892135778,
                        "poseId": 1892135778,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0523.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1894591672,
                        "poseId": 1894591672,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0522.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1894954048,
                        "poseId": 1894954048,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0520.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1909848851,
                        "poseId": 1909848851,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0589.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1924059590,
                        "poseId": 1924059590,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0424.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1924119908,
                        "poseId": 1924119908,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0425.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1930229015,
                        "poseId": 1930229015,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0252.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1933199021,
                        "poseId": 1933199021,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0251.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1936196267,
                        "poseId": 1936196267,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0253.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1944097339,
                        "poseId": 1944097339,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0250.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1964739332,
                        "poseId": 1964739332,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0420.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1966101718,
                        "poseId": 1966101718,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0423.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1966929822,
                        "poseId": 1966929822,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0422.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1967226421,
                        "poseId": 1967226421,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0427.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1968054988,
                        "poseId": 1968054988,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0278.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1971299526,
                        "poseId": 1971299526,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0421.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1972175045,
                        "poseId": 1972175045,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0360.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1972523287,
                        "poseId": 1972523287,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0361.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1975493544,
                        "poseId": 1975493544,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0362.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1978464594,
                        "poseId": 1978464594,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0279.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1982092415,
                        "poseId": 1982092415,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0270.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1982426195,
                        "poseId": 1982426195,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0271.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1984577683,
                        "poseId": 1984577683,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0276.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1984670476,
                        "poseId": 1984670476,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0548.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1986831580,
                        "poseId": 1986831580,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0549.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1987483931,
                        "poseId": 1987483931,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0272.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1989682623,
                        "poseId": 1989682623,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0273.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1992456760,
                        "poseId": 1992456760,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0275.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1995350912,
                        "poseId": 1995350912,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0277.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 1998878370,
                        "poseId": 1998878370,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0702.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2001274785,
                        "poseId": 2001274785,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0583.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2008765736,
                        "poseId": 2008765736,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0701.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2010760762,
                        "poseId": 2010760762,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0700.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2030513444,
                        "poseId": 2030513444,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0387.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2030702433,
                        "poseId": 2030702433,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0381.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2034605868,
                        "poseId": 2034605868,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0384.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2038383102,
                        "poseId": 2038383102,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0385.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2042303673,
                        "poseId": 2042303673,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0382.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2044971855,
                        "poseId": 2044971855,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0386.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2045640691,
                        "poseId": 2045640691,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0383.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2045714509,
                        "poseId": 2045714509,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0547.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2045829213,
                        "poseId": 2045829213,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0380.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2047960961,
                        "poseId": 2047960961,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0482.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2049991961,
                        "poseId": 2049991961,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0483.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2056150913,
                        "poseId": 2056150913,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0481.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2057968427,
                        "poseId": 2057968427,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0261.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2060267409,
                        "poseId": 2060267409,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0266.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2061006815,
                        "poseId": 2061006815,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0480.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2064553120,
                        "poseId": 2064553120,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0238.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2070611194,
                        "poseId": 2070611194,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0239.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2072755018,
                        "poseId": 2072755018,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0489.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2078994929,
                        "poseId": 2078994929,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0488.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    },
                    {
                        "viewId": 2088961079,
                        "poseId": 2088961079,
                        "path": "C:/Users/prodis/Videos/capture_mov_new/frame_0247.jpg",
                        "intrinsicId": 3597160332,
                        "rigId": -1,
                        "subPoseId": -1,
                        "metadata": "{\"ImageDescription\": \"Lavc63.1.102\", \"jpeg:subsampling\": \"4:2:0\", \"oiio:ColorSpace\": \"sRGB\"}"
                    }
                ],
                "intrinsics": [
                    {
                        "intrinsicId": 3597160332,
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
                        "serialNumber": "C:\\Users\\prodis\\Videos\\capture_mov_new",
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
                "size": 552,
                "split": 23
            },
            "uid": "36369874b43a2ae3e40f9d5bad4a33687bbda4fc",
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
                "size": 552,
                "split": 46
            },
            "uid": "b899df46bf5438e589939dcdec04842508fd4e4e",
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
                "size": 552,
                "split": 14
            },
            "uid": "b8229140a9e6139d91ca35b9353e2913fe0c1a4e",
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
                "size": 552,
                "split": 28
            },
            "uid": "07db09fc68d257531b32f8270a7e3d1ab64ea7c0",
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
                "size": 552,
                "split": 1
            },
            "uid": "1781cf9ac5c7474602394c13d5e6d359e85d612e",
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
            "uid": "c65f7aadb697c73499b9cac0499c2d8fa7d2b258",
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
            "uid": "c43f065ec92a964b92d40c3a0776c3dcf059767b",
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
                "size": 552,
                "split": 14
            },
            "uid": "e1d1e93b91c18e4c32c0f04dbb687e45bbdd4ced",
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
                "size": 552,
                "split": 1
            },
            "uid": "fc48b706f223541cfea646812fdc4c1060a83e33",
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
            "uid": "a674d3ec58d9e01b4decf59cac2c0c253eb877fe",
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
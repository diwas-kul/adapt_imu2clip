# src/models/__init__.py
"""
Model wrappers that import from your existing codebase.
These are thin wrappers around your existing models.
"""

import sys
sys.path.insert(0, '/home/diwas/PhD/Code')

# Import from your existing models
from models.deepconvlstm import DeepConvLSTM
from models.resnet_models import ResNet18_Image
from models.pytorchvideo_models import X3D_Video
from models.base_models import BaseEncoder

from .clip_encoder import CLIPVisualEncoder

__all__ = [
    'DeepConvLSTM',
    'ResNet18_Image', 
    'X3D_Video',
    'BaseEncoder',
    'CLIPVisualEncoder'
]
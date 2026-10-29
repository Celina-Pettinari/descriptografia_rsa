from setuptools import setup, Extension

busca_module = Extension(
    'busca',
    sources=['main.cpp', 'busca_primos.cpp'],
    libraries=['gmpxx', 'gmp'],
    language='c++',
    extra_compile_args=['-std=c++11'],
)

setup(
    name='busca',
    version='1.0',
    description='Módulo em C++ para busca de números primos',
    ext_modules=[busca_module],
)

#define PY_SSIZE_T_CLEAN

#include "busca_primos.h"
#include <Python.h>

static PyObject* init(PyObject* self, PyObject* args)
{
    const char* nome;
    long loop;
    
    if (!PyArg_ParseTuple(args, "sl", &nome, &loop))
    {
        return NULL;
    }
    
    busca primos(nome);
    primos.init(loop);
    primos.close();
    
    Py_RETURN_NONE;
}


static PyMethodDef BuscaMethods[] = {
    {"init", init, METH_VARARGS, "Inicia a busca por numeros primos"},
    {NULL, NULL, 0, NULL}
};


static struct PyModuleDef buscamodule = {
    PyModuleDef_HEAD_INIT,
    "busca",
    NULL,
    -1,
    BuscaMethods
};


PyMODINIT_FUNC PyInit_busca(void) {
    return PyModule_Create(&buscamodule);
}

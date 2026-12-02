#include "Backend.h"
#include <QRandomGenerator>

Backend::Backend(QObject *parent)
    : QObject{parent}
{}

void Backend::generateNumber(int min, int max)
{
    if (max <= min) {
        emit numberEmitted(min);
        return;
    }
    const int randNum = QRandomGenerator::global()->bounded(min, max);
    emit numberEmitted(randNum);
}
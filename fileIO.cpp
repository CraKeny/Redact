#include "fileIO.h"
#include <nlohmann/json.hpp>
#include <fstream>
using json = nlohmann::json;


fileIO::fileIO(QObject *parent): QObject(parent){
    dataFilePath = "cards_data.json";
    loadData();
}

json fileIO::cards() const {
    return data_arr;
}

bool fileIO::addCard(const QString& title,
                          const QString& content,
                          const QString& start,
                          const QString& deadline,
                          int priority){
    json data;
    data["title"] = title;
    data["content"] = content;
    data["start"] = start;
    data["deadline"] = deadline;
    data["priority"] = priority;
    data["createdAt"] = QDateTime::currentDateTime().toString(Qt::ISODate);

    data_arr.append(data);
    emit cardsChanged();
    return true;
}

bool fileIO::deleteCard(int index){
    data_arr.erase(index);
    emit cardsChanged();
    return true;
}

void fileIO::update(){
    saveData();
}

json fileIO::loadData(){
    std::ifstream file(dataFilePath);
    data_arr.clear();
    file >> data_arr;
    file.close();
    return data_arr;
}

void fileIO::saveData(){
    std::ofstream file(dataFilePath);
    file << data_arr.dump(4);
    file.close();
}
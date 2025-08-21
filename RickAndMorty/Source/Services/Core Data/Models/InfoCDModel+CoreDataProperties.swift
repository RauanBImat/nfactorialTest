//
//  InfoCDModel+CoreDataProperties.swift
//  RickAndMorty
//
//  Created by Rauan on 19.08.2025.
//
//

import Foundation
import CoreData

extension InfoCDModel {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<InfoCDModel> {
        return NSFetchRequest<InfoCDModel>(entityName: PersistentConstants.infoModel)
    }

    @NSManaged public var characterCount: Int16
    @NSManaged public var characterPages: Int16
    @NSManaged public var locationPages: Int16
    @NSManaged public var locationCount: Int16
    @NSManaged public var episodeCount: Int16
    @NSManaged public var episodePages: Int16

}

extension InfoCDModel : Identifiable {}

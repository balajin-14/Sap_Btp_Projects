using { billingApp.db as db } from '../db/schema';

service DealerService {

    entity Dealers as projection on db.Dealers;
    entity Models  as projection on db.Models;

}
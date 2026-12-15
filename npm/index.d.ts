declare module '@apiverve/historicalfigures' {
  export interface historicalfiguresOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface historicalfiguresResponse {
    status: string;
    error: string | null;
    data: HistoricalFiguresData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface HistoricalFiguresData {
      query:    null | string;
      count:    number | null;
      people:   Person[];
      dataAsOf: Date | null;
  }
  
  interface Person {
      id:            null | string;
      name:          null | string;
      description:   null | string;
      gender:        null | string;
      birthDate:     Date | null;
      birthYear:     number | null;
      birthPlace:    null | string;
      deathDate:     Date | null;
      deathYear:     number | null;
      deathPlace:    null | string;
      ageAtDeath:    number | null;
      era:           null | string;
      centuries:     (null | string)[];
      nationality:   (null | string)[];
      occupations:   (null | string)[];
      knownFor:      (null | string)[];
      positionsHeld: (null | string)[];
      awards:        any[];
      education:     any[];
      alsoKnownAs:   (null | string)[];
  }

  export default class historicalfiguresWrapper {
    constructor(options: historicalfiguresOptions);

    execute(callback: (error: any, data: historicalfiguresResponse | null) => void): Promise<historicalfiguresResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: historicalfiguresResponse | null) => void): Promise<historicalfiguresResponse>;
    execute(query?: Record<string, any>): Promise<historicalfiguresResponse>;
  }
}


//////////////////////////////////////////////////
//  MailChimp Data Access Components
//  Copyright © 1998-2020 Devart. All right reserved.
//////////////////////////////////////////////////

{$I MailChimpDac.inc}
unit MailChimpPropsUni;

interface

uses
   CRProps;

const
  prMailChimpBase = 2000;

  prApiKey            = prMailChimpBase + 1;
  prMergeCustomFields = prMailChimpBase + 2;
  prApiVersion        = prMailChimpBase + 3;

implementation

end.

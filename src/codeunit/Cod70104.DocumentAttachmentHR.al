codeunit 70104 "Document Attachment HR"
{
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", 'OnBeforeInsertAttachment', '', false, false)]
    procedure OnBeforeInsertAttachment(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        ID: Integer;
        DocAttachment: Record "Document Attachment";
        Property: Record Property;
    begin
        case RecRef.Number of
            Database::Property:
                begin
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment."No." := FieldRef.Value;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Page, page::"Document Attachment Factbox", 'OnBeforeDrillDown', '', false, false)]
    procedure OnBeforeDrillDown(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        property: Record Property;
    begin
        case DocumentAttachment."Table ID" of
            Database::Property:
                begin
                    RecRef.Open(Database::Property);
                    if property.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(property);
                end;

        end;
    end;


    [EventSubscriber(ObjectType::Page, page::"Document Attachment Details", 'OnAfterOpenForRecRef', '', false, false)]

    procedure OnAfterOpenForRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        DocNo: Code[20];
        LineNo: Integer;
    begin
        case RecRef.Number of
            Database::Property:
                begin
                    FieldRef := RecRef.Field(1);
                    DocNo := FieldRef.Value;
                    DocumentAttachment.SetRange("No.", DocNo);
                end;
        end;
    end;
}
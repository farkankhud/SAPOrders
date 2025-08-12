sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'app.sap.saporders',
            componentId: 'ItemsObjectPage',
            contextPath: '/Header/navToItems'
        },
        CustomPageDefinitions
    );
});
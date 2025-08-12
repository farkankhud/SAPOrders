sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'app/sap/saporders/test/integration/FirstJourney',
		'app/sap/saporders/test/integration/pages/HeaderList',
		'app/sap/saporders/test/integration/pages/HeaderObjectPage',
		'app/sap/saporders/test/integration/pages/ItemsObjectPage'
    ],
    function(JourneyRunner, opaJourney, HeaderList, HeaderObjectPage, ItemsObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('app/sap/saporders') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheHeaderList: HeaderList,
					onTheHeaderObjectPage: HeaderObjectPage,
					onTheItemsObjectPage: ItemsObjectPage
                }
            },
            opaJourney.run
        );
    }
);
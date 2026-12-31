{{flutter_js}}
{{flutter_build_config}}

// On a tablet or a computer, the app runs in a phone-size screen with black
// bands around it. On a phone it takes the whole page.
const isPhone = !window.matchMedia("(min-width: 500px) and (min-height: 500px)").matches;

_flutter.loader.load({
  onEntrypointLoaded: async (engineInitializer) => {
    let hostElement;
    if (!isPhone) {
      document.documentElement.style.cssText = "height: 100%; background: #000";
      document.body.style.cssText = "height: 100%; margin: 0; display: grid; place-items: center; overflow: hidden; background: #000";
      hostElement = document.createElement("main");
      hostElement.style.cssText = "position: relative; overflow: hidden; width: min(100%, 430px); height: min(100%, 932px)";
      document.body.append(hostElement);
    }
    const appRunner = await engineInitializer.initializeEngine({ hostElement });
    await appRunner.runApp();
  },
});

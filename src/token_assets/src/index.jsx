import React from "react";
import { createRoot } from "react-dom/client";
import App from "./components/App";
import { AuthClient } from "@dfinity/auth-client";

const container = document.getElementById("root");
const root = createRoot(container);
const authClient = await AuthClient.create();

if(await authClient.isAuthenticated()){
  handleAuthenticated(authClient);
}else{
  await authClient.login({
    identityProvider: "https://identity.ic0.app/#authorize",
    onSuccess: () => {
     handleAuthenticated(authClient);
    }
  });
}

async function handleAuthenticated(authClient){
    ReactDOM.render(<App/>, document.getElementById("root"));
}





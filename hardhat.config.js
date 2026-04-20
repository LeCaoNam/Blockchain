require("@nomicfoundation/hardhat-toolbox");

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.19",
  networks: {
    ganache: {
      url: "http://127.0.0.1:7545",
      chainId: 1337,
      accounts: [
            "0x2145727c64652397a829383e52e257e53ae1434110aced90a47f550ef976007e"
      ]
    }
  }
};
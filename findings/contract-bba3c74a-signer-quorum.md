---
id: contract-bba3c74a-signer-quorum
format: 2
title: "Bridge vault releases ETH and tokens on two of three forgeable custodian keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the vault's holdings, two more its cold store's; its team can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0xfc0d3b94ac5a78e25520bf24ee18d5276535cbc656ce034bc3196630c777ab13.sol"
  proxy_of: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 146361
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check post-quantum custodian signatures on releases."
evidence_level: executed
checks:
- id: "rec"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "60018682858560405160008152602001604052604051611f359493929190612fd9565b6020604051602081039080840390855afa15"
  says: "each signature is recovered by a STATICCALL to address 1 given all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "sig65"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "5b60008151604114611ef357600080fd"
  says: "each signature must be 65 bytes"
  for:
  - evidence-1
- id: "hot"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "600060058281548110611ad257fe5b60009182526020822001546001600160a01b0316"
  says: "the verifier reads the custodians array in slot 5"
  for:
  - what
  - evidence-1
- id: "eq"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "6001600160a01b0316826001600160a01b03161415611b2957836001019350"
  says: "a custodian counts when a recovered address equals it"
  for:
  - what
  - evidence-1
- id: "thr"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "5b60055460028102600381066119f357600390046119fb565b60039004600101"
  says: "the threshold is two thirds of the custodian count (rounded up past it when not exact)"
  for:
  - what
  - evidence-1
  - justification
- id: "relverify"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "208260006119db56"
  says: "the release hash is checked against the hot custodian set (flag 0)"
  for:
  - what
  - evidence-1
- id: "upverify"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "208260016119db56"
  says: "the upgrade hash is checked against the cold custodian set (flag 1)"
  for:
  - notes
- id: "up"
  bytecode: "0x8913361f10a407b71cc8d0658aca7a65e355ab83"
  has: "5b6110ac611992565b6110b46119b756"
  says: "upgradeImpl first requires a WhitelistAdmin caller and a paused contract"
  for:
  - upgradeable
  - justification
  - action
- id: "impl-slot"
  storage: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008913361f10a407b71cc8d0658aca7a65e355ab83"
  says: "the proxy runs 0x8913361f"
  for:
  - proxy_of
  - upgradeable
- id: "cust0"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["0"]
  is: "0x2b8b7e490b5316be27cc3326546d2487dc0d668c"
  says: "custodian 0"
  for:
  - what
- id: "cust1"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["1"]
  is: "0xbfda208020f44091c5a45892088994079c2ae89b"
  says: "custodian 1"
  for:
  - what
- id: "cust2"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["2"]
  is: "0x0964b0ad7f28773d3c55dc8bef023148d92da6c0"
  says: "custodian 2"
  for:
  - what
- id: "cust3"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "custodians(uint256)(address)"
  args: ["3"]
  reverts: true
  says: "there are 3 custodians"
  for:
  - what
- id: "admin-ms"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "isWhitelistAdmin(address)(bool)"
  args: ["0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"]
  is: "true"
  says: "the multisig 0xbd41b709 holds the WhitelistAdmin role"
  for:
  - notes
  - justification
- id: "ms-owners"
  call: "0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"
  fn: "getOwners()(address[])"
  is: ["0xaed159dbd34f054d923beb57c936e1e62831542b", "0xa9a98a59c0e2693e889aed4790a250ade65eab28", "0x019e507097fa56ec2e32a30805053f1fa295025e"]
  says: "the multisig has three owners"
  for:
  - notes
  - justification
- id: "ms-required"
  call: "0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"
  fn: "required()(uint256)"
  is: "2"
  says: "two of them must confirm"
  for:
  - notes
  - justification
- id: "cm-ok"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x0c660be4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002b8b7e490b5316be27cc3326546d2487dc0d668c000000000000000000000000bfda208020f44091c5a45892088994079c2ae89b0000000000000000000000000964b0ad7f28773d3c55dc8bef023148d92da6c0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000094ecf11807e6286b12c518440a9e26751a5093e900000000000000000000000070234b0a950472b199b1326d7f04071dbd37f150000000000000000000000000a6cecc5cc10cb56dc1ac2b77c995025dc5c89d19"
  from: "0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02"
  is: "0x"
  says: "changeMember succeeds from the WhitelistAdmin multisig"
  for:
  - notes
  - justification
- id: "cm-other"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x0c660be4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002b8b7e490b5316be27cc3326546d2487dc0d668c000000000000000000000000bfda208020f44091c5a45892088994079c2ae89b0000000000000000000000000964b0ad7f28773d3c55dc8bef023148d92da6c0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000094ecf11807e6286b12c518440a9e26751a5093e900000000000000000000000070234b0a950472b199b1326d7f04071dbd37f150000000000000000000000000a6cecc5cc10cb56dc1ac2b77c995025dc5c89d19"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "caller does not have the WhitelistAdmin role"
  says: "changeMember reverts from another account"
  for:
  - notes
  - justification
- id: "tx-release"
  tx: "0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37"
  to: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  ok: true
  says: "a real release sent to this vault succeeded"
  for:
  - evidence-2
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbba3c74a006f199193645e35a936b75b605cb2bc"]
  is: "3012500000000000001"
  says: "the vault holds 3.0125 ETH"
  for:
  - what
  - notes
- id: "not-paused"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused at the block, so releases run"
  for:
  - notes
- id: "cold-count"
  storage: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000006"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "the cold custodian set that signs upgrades has three members"
  for:
  - notes
  - justification
- id: "store"
  storage: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  slot: "0x000000000000000000000000000000000000000000000000000000000000000b"
  is: "0x000000000000000000000000230731528a32a11122426e7688e8d9050a484a77"
  says: "the vault names its cold store"
  for: [what, evidence-3, notes]
- id: "store-obeys"
  storage: "0x230731528a32a11122426e7688e8d9050a484a77"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000bba3c74a006f199193645e35a936b75b605cb2bc"
  says: "the store names the vault as the one account it obeys"
  for: [what, notes]
- id: "store-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x230731528a32a11122426e7688e8d9050a484a77"]
  is: "509624842843155169791"
  says: "the store holds 509.62 ETH"
  for: [evidence-3, notes]
- id: "store-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x230731528a32a11122426e7688e8d9050a484a77"]
  is: "825556504772"
  says: "and 825,556 USDT"
  for: [evidence-3, notes]
- id: "store-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x230731528a32a11122426e7688e8d9050a484a77"]
  is: "137250641727"
  says: "and 137,250 USDC"
  for: [evidence-3, notes]
- id: "store-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x230731528a32a11122426e7688e8d9050a484a77"]
  is: "1050285282"
  says: "and 10.5 WBTC"
  for: [evidence-3, notes]
- id: "cold-pays"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x26f589ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ba07726752c8981ff000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041209353b2122c479f89c60b753fd46757d33bfb91003c1e3f2c6b2e68fd354adc2e753b33b98636a5b86f6ee589637daae02af8f014cbdaba2ba2011d2300e8da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041008a9cbd06d2c924418459d560c3c51e2909bdaa2a2ff353e2519447ea69bc0b3b2a22b387df996a0529638046a953cebf5622ceecb543d8a7965b2c7facf8b21b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4a62316623ad457f02cdc5d997ded67a383ec569"
  override:
    "0xbba3c74a006f199193645e35a936b75b605cb2bc":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569"
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1": "0x00000000000000000000000099c851eaa3c3976914d63b822c67e201ec0bfbb8"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f": "0x00000000000000000000000058da990a8f4a3a6ca7cb6315d68a140105917352"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40": "0x000000000000000000000000c171033d5cbff7175f29dfd3a63dda3d6f8f385e"
  is: "0x"
  says: "with test keys in place of the custodians, two cold signatures and a hot custodian as sender move the store's ETH to the vault"
  for: [what, justification, evidence-3, notes]
- id: "cold-stranger"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x26f589ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ba07726752c8981ff000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041209353b2122c479f89c60b753fd46757d33bfb91003c1e3f2c6b2e68fd354adc2e753b33b98636a5b86f6ee589637daae02af8f014cbdaba2ba2011d2300e8da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041008a9cbd06d2c924418459d560c3c51e2909bdaa2a2ff353e2519447ea69bc0b3b2a22b387df996a0529638046a953cebf5622ceecb543d8a7965b2c7facf8b21b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbba3c74a006f199193645e35a936b75b605cb2bc":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569"
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1": "0x00000000000000000000000099c851eaa3c3976914d63b822c67e201ec0bfbb8"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f": "0x00000000000000000000000058da990a8f4a3a6ca7cb6315d68a140105917352"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40": "0x000000000000000000000000c171033d5cbff7175f29dfd3a63dda3d6f8f385e"
  reverts_with: "not custodian"
  says: "another account can't send it"
  for: [notes]
- id: "cold-hot-keys"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x26f589ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ba07726752c8981ff000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414c9ffd399120f2ec92ea25dfc768e101be6847760cf1f2e204c43dbbcf429052057223ead63eedd01178473546ebe1b53596c2d244393776c1de5523c42b13ca1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041da6573b004afd7c8f5b7a86060e36f571954971cfb66dc14c3896c60c658f40a755af787f106a16c3ea1a2e623121674d134b0706dbd191bbe522d7b4852cfd71b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4a62316623ad457f02cdc5d997ded67a383ec569"
  override:
    "0xbba3c74a006f199193645e35a936b75b605cb2bc":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569"
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1": "0x00000000000000000000000099c851eaa3c3976914d63b822c67e201ec0bfbb8"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f": "0x00000000000000000000000058da990a8f4a3a6ca7cb6315d68a140105917352"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40": "0x000000000000000000000000c171033d5cbff7175f29dfd3a63dda3d6f8f385e"
  reverts_with: "insufficient signatures"
  says: "two hot signatures are refused there"
  for: [what, notes]
- id: "hot-pays"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x11eaf6010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000babababababababababababababababababababa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029ce8cca01dd400100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000a666f726765642d455448000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041495b804f5af2e9c4bf642945871e86726a351dcd93a1c5500861863a906ff53553de367dcac2b9a4a151ddb9bb8f1b91bdda798c94f775944837cff1be876e391b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e1c89d9e9162c12b26ddbfbf7b9db0476dc09d576d8ad79e870348f9617d0b73002c788b0d89bd5bb1638ef368a73614f7f8f9e0fbd4a4d4ddad6e6392463c9c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbba3c74a006f199193645e35a936b75b605cb2bc":
      stateDiff:
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569"
        "0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1": "0x00000000000000000000000099c851eaa3c3976914d63b822c67e201ec0bfbb8"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f": "0x00000000000000000000000058da990a8f4a3a6ca7cb6315d68a140105917352"
        "0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40": "0x000000000000000000000000c171033d5cbff7175f29dfd3a63dda3d6f8f385e"
  is: "0x"
  says: "two hot signatures release the vault's ETH, sent by any account"
  for: [what, justification, notes]
- id: "pauser"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x8456cb59"
  from: "0x7808501d56feb39533c151939e69ef1b89d30026"
  is: "0x"
  says: "one live account can pause the vault, which an upgrade needs"
  for: [justification, notes]
- id: "pauser-other"
  call: "0xbba3c74a006f199193645e35a936b75b605cb2bc"
  data: "0x8456cb59"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "does not have the Pauser role"
  says: "another account can't"
  for: [notes]
- id: "record"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1956c47fa105ef0cb3b9c88f65f3d299c3542222/custody-leads/README.md"
  says: "the fork runs: both keys' sets took the store's and the vault's ETH, USDT, USDC and WBTC, and the upgrade went through"
  for: [justification, evidence-3, action, notes]
- id: "paid-in"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5f76305c65309fb48bbf909473ac5ff624df19c5/money-owners/README.md"
  says: "2,248 accounts paid in the USDT and 1,774 the ETH; what came in less what went out is what the vault and its store hold"
  for: [whose, notes]
- id: "a-deposit"
  tx: "0xb78b45b77a51c688df80b414d872664e84bce378f28023428a9e77f2622b4274"
  to: "0x02a9656f6851527e2199ce0ad3c15adddbaf734f"
  ok: true
  says: "a user's deposit of 10 USDT, near the block"
  for: [whose, notes]
- id: "a-deposit-lands"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000911e3c4e65a52b0582d41c0f7f7f9b97b52a9662", "0x000000000000000000000000bba3c74a006f199193645e35a936b75b605cb2bc"]
  from: 26700602
  to: 26700602
  count: 1
  says: "it went from the user's account to the vault"
  for: [whose, notes]
- id: "ms-owner-1"
  code: "0xaed159dbd34f054d923beb57c936e1e62831542b"
  is: empty
  says: "owner 1 of that multisig is an account without code"
  for: [justification, notes]
- id: "ms-owner-2"
  code: "0xa9a98a59c0e2693e889aed4790a250ade65eab28"
  is: empty
  says: "owner 2 of that multisig is an account without code"
  for: [justification, notes]
- id: "ms-owner-3"
  code: "0x019e507097fa56ec2e32a30805053f1fa295025e"
  is: empty
  says: "owner 3 of that multisig is an account without code"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the release verifier recovers 65-byte signatures at address 1 against slot 5's custodians with a two-of-three threshold, a real release passed, and the multisig gates changeMember"
  claims: "97ebc402e6845842ad8510222436a29bd83616632e100efa9a06198b72057c3f"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `whose: users` is backed: paid-in (pinned record), a real 10 USDT deposit and its transfer from a user account to the vault all name whose. 39 checks ok; MEDIUM holds (2-of-3 multisig upgrade)."
  claims: "fed7e8c1471da228461d9fb61c6a75dde5bb0f6853db111d4eb2abf91f0615bc"
related:
- contract-bba3c74a-rotate-signer-before-migrating
---

## What happens

This bridge vault pays out ETH and tokens when two of its three custodian keys sign with ECDSA. Most of the money sits in its cold store, which pays only to the vault, on two of three other keys. A quantum attacker who forges two keys takes the vault's part; with four, both parts.

## Evidence

- [The code](https://etherscan.io/address/0x8913361f10a407b71cc8d0658aca7a65e355ab83#code) recovers each signature with ecrecover and needs matches with two thirds of the stored custodians.
- [A real release](https://etherscan.io/tx/0xa5a63019287f842926fcf814d7163dee49f1894afe11e640b9079e7c7a14bc37) succeeded on custodian signatures.
- [The cold store](https://etherscan.io/address/0x230731528a32a11122426e7688e8d9050a484a77) held 509.62 ETH, 825,556 USDT, 137,250 USDC and 10.5 WBTC. A [fork run](https://github.com/ethereum/pq-chain-analysis/blob/1956c47fa105ef0cb3b9c88f65f3d299c3542222/custody-leads/README.md) took all of it with four forged keys.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. The release function (0x11eaf601) requires not paused (it is not, at the block) and an unused id, hashes the release and calls the verifier, which wants 65-byte signatures, recovers each by STATICCALL to address 1 and counts those equal to a custodian in slot 5; the threshold for three custodians is two. The cold store 0x23073152 (vault slot 11) pays only to the vault, by 0x26f589ff: two of the three cold custodians (slot 6) sign, and a hot custodian's own account sends it. The hot release then pays anyone.

changeMember rewrites the custodians and upgradeImpl the code; both need the WhitelistAdmin, a 2-of-3 multisig, and upgradeImpl a paused contract and the cold custodians' signatures (three are set). The one pauser is 0x7808501d, which last paused it in block 13,546,741. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- Whose money: the bridge's users paid it in, and it is what they haven't been paid back. The operator's fees aren't marked on chain.
- eth_getCode at block 26,734,000: 4,215 bytes
- EIP-1967 implementation slot at block 26,734,000: 0x8913361f10a407b71cc8d0658aca7a65e355ab83
- EIP-1967 admin slot empty and no standard upgrade function in the implementation; its own upgradeImpl changes the code
- Sourcify and Etherscan for 0xbba3c74a006f199193645e35a936b75b605cb2bc: not verified
- Sourcify and Etherscan for 0x8913361f10a407b71cc8d0658aca7a65e355ab83: not verified
- value at block 26,734,000: 3.01 ETH + 13 priced tokens = $146,361; the cold store's $2,284,358 is not in `value.usd`, which counts this address
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,734,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: an upgrade, or new custodians that release the funds to a new vault).
- 2026-12-29: the cold store added, state read again at block 26,734,000 (#209). MEDIUM kept: the upgrade was run on a fork.
- 2026-12-29: `whose` backed by who paid in, and the multisig's owners read (#6441). MEDIUM kept under the ruling on #6482: an upgrade changes both checks.

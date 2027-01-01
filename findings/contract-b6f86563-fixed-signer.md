---
id: contract-b6f86563-fixed-signer
format: 2
title: "Coins bridged here are lost if this module's one validator takes real code"
status: confirmed
severity: CRITICAL
justification: "If its validator takes real code, coins sent here are lost; nobody can switch the module for 11 of 14 contracts."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6f86563ffb3eafe60421f503c7e60766d960374#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
unfixed: third-party
action: "Before the validator moves to real code, warn holders to bring their coins home and stop sending them."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb6f86563ffb3eafe60421f503c7e60766d960374']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: path-route-ism
  call: "0x4ec37b685e812fc7732554587d68564b0ab34698"
  data: "0xde523cf3"
  is: "0x000000000000000000000000bba8ce5ae24d173135955890817c384dcb9ed5e0"
  at: 26700000
  says: "the coin names this module, which its deployer holds"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xbba8ce5ae24d173135955890817c384dcb9ed5e0"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001863d0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004ec37b685e812fc7732554587d68564b0ab346980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000b6f86563ffb3eafe60421f503c7e60766d960374"
  at: 26700000
  says: "for a message from Elysium, 0xbba8ce5a asks 0xb6f86563"
  for: [evidence-3, what, justification]
- id: module-fixed
  call: "0x72b3288863ba7d39b329667baa4878a19d4db9f7"
  data: "0x2e779beb000000000000000000000000b6f86563ffb3eafe60421f503c7e60766d960374"
  from: "0xc9227e195cfa9a474108f37053d3015e3039d68c"
  reverts_with: "0x682a9065"
  at: 26700000
  says: "the deployer refuses a new module even from the one account that could set it"
  for: [evidence-3, what, justification, action, notes]
- id: coin-no-owner
  call: "0x4ec37b685e812fc7732554587d68564b0ab34698"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  at: 26700000
  says: "the coin has no owner"
  for: [what, justification, notes]
- id: coin-supply
  call: "0x4ec37b685e812fc7732554587d68564b0ab34698"
  fn: "totalSupply()(uint256)"
  is: "1000000000000000000000000000"
  at: 26700000
  says: "the coin is live: a billion exist on Ethereum"
  for: [what, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  has: "000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5f4f5b8599b216113b2c480f7ebee693d15139b83636e0c98f30516bd21dcce5300066b82cf5789e3dff355490636dfd9e36a27dad3abb29a6705bb2b4afcf4de6197dbe14643cf09c3e44e07f0d8775d5cf5a74a17ca5649ee9754314195fc6a51ca07771b", "0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xb6f86563ffb3eafe60421f503c7e60766d960374"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5f4f5b8599b216113b2c480f7ebee693d15139b83636e0c98f30516bd21dcce5300066b82cf5789e3dff355490636dfd9e36a27dad3abb29a6705bb2b4afcf4de6197dbe14643cf09c3e44e07f1d8775d5cf5a74a17ca5649ee9754314195fc6a51ca07771b", "0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xaae5c1ce17aafd1edad79164f6cbcd8f9db6d7eb7bfb0b4ab8ace13f02a60730"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: interchainSecurityModule()(address)
  is: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x0dc0deb0c095b871acaf108b454177e5cf65ebf5'
  fn: route(bytes)(address)
  args:
  - '0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100'
  is: '0x5f89a0dc38a657f821890d92606be6c8eddac838'
  says: the routing module sends this origin to 0x5f89a0dc38a657f821890d92606be6c8eddac838
  for:
  - notes
- id: route-step-2
  call: '0x5f89a0dc38a657f821890d92606be6c8eddac838'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100'
  is:
  - - '0x1227e98d6b51ebae3a725e51acf416227966db76'
    - '0xb6f86563ffb3eafe60421f503c7e60766d960374'
  - 2
  says: the module's tree includes 0xb6f86563ffb3eafe60421f503c7e60766d960374 for this origin
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 1 validators and threshold 1 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "580d14da7285eef18bee7ea4e81d629564961292d9dc1b3f21ea507bac8de7e9"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 07 on #6034 (comment 8165540534), for claims 2bbbf6c21427; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match one validator, 1-of-1 threshold, fixed module and 11 of 14 routes with no switch."
  claims: "bf2cdb4171a25fb092d4dfc0160c5bade01ad688c62003dc466cae3571a6a627"
---

## What happens

This Hyperlane module passes messages from Elysium only when its one fixed validator signs. 14 contracts that pay out tokens rely on it, and nobody can switch it for 11. If it takes real code, coins sent here are burnt there and never minted. Users can't make one vouch.

## Evidence

- [The module](https://etherscan.io/address/0xb6f86563ffb3eafe60421f503c7e60766d960374#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xaae5c1ce17aafd1edad79164f6cbcd8f9db6d7eb7bfb0b4ab8ace13f02a60730) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A coin that relies on it](https://etherscan.io/address/0x4ec37b685e812fc7732554587d68564b0ab34698#code) reads its module from a deployer that can set it only once; the coin has no owner.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0x0dc0deb0c095b871acaf108b454177e5cf65ebf5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 15 reach this module. 14 pay out tokens and can't pass a message once this validator is gone. Nobody can change the module for 11: 0x10926daa, 0x2446b94d, 0x2d563ac4, 0x35669c24, 0x43461e17, 0x4ec37b68, 0x562569b7, 0x5a83ee23, 0x6f83ad17, 0x9df99d25, 0xb364b9a9. They are coins of one launchpad: sending one burns it on its chain and mints it here, and their deployer 0x72b32888 fixed the module at launch. 3 have an account that can: 0xc7e0ace8, 0x501b17e5, 0xb66d56a6. The last one holds no tokens. No bridge transfer to or from Ethereum was on record for them at the block; that doesn't set the rating. Rated CRITICAL by most of them (the census on #6070 and #6098): people who send coins would lose them, and no update path exists.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,694,609.

- Route check: Routes naming it at the block: HyperlaneAdapterV4 0x0dc0deb0c095b871acaf108b454177e5cf65ebf5. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to CRITICAL by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.

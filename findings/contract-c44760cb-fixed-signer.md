---
id: contract-c44760cb-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f#code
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
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc44760cb390d802df4a65f35a2a8c21d09c1982f']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0x2ee05a650b3c13020d7425c77e5b129f0248e2be'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the contract names no module of its own, so the Mailbox's default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e790010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000aff06a0cdcd30965160709f8e56e9b0eb54b177a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e790010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000aff06a0cdcd30965160709f8e56e9b0eb54b177a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ce6027984a42b101103a95d8d70b5d092034fe4a"
  at: 26700000
  says: "for a message from Mitosis, 0x5777ee08 hands the check to 0xce602798"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xce6027984a42b101103a95d8d70b5d092034fe4a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010001e790010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000aff06a0cdcd30965160709f8e56e9b0eb54b177a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004042f8e0701e81bbbf749cb8cc3b7db90b31e777000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  at: 26700000
  says: "0xce602798 wants one of its two modules, 0xc44760cb among them"
  for: [evidence-3, what, justification]
- id: money-nfts
  call: "0x027da47d6a5692c9b5cb64301a07d978ce3cb16c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"]
  is: "1290"
  at: 26700000
  says: "this contract holds 1,290 MorseDN404 NFTs for users"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"
  data: "0x0e72cc06000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  from: "0x2ee05a650b3c13020d7425c77e5b129f0248e2be"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xaff06a0cdcd30965160709f8e56e9b0eb54b177a"
  data: "0x0e72cc06000000000000000000000000c44760cb390d802df4a65f35a2a8c21d09c1982f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x340058f071e8376c2ecff219e1e6620deea8a3c7", "0x401f25ff73769ed85bdb449a4347a4fd2678acfe", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  has: "000000000000000000000000340058f071e8376c2ecff219e1e6620deea8a3c7000000000000000000000000401f25ff73769ed85bdb449a4347a4fd2678acfe0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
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
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000001e4de25c3b07c8df66d4c193693d8b5f3b431d51315feb75a15e3534a437103e5899728d12d967ed2c7ecaec3869dbdaec13403300009f26b3fe446d801696eed015c04dd7fe4a59a57dcd9b5f31426bdc75c8b3fba1f8cd34b4d6633fcd052aaf17e4301159b44aa98557135d278f12e644353b2def26541ba9a847fbb03c0fd34a88a19e3785ffbd680ba48d029d733a5c644e9dbfc6e58f0dac91a3216bce1e83b74fac7534c27d050772e9f2cb16fda2baf2bad762e96d1bc89cbfc99ed95c61d44c8a1eb8eab7723f632e68c40ec37b7c2b91f99d3eba173b10ddd4c8669c0e7cfe016bbbbebf6224bcc0ce2250412b3cc2b081ed7ad2db1c", "0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000001e4de25c3b07c8df66d4c193693d8b5f3b431d51315feb75a15e3534a437103e5899728d12d967ed2c7ecaec3869dbdaec13403300009f26b3fe446d801696eed015c04dd7fe4a59a57dcd9b5f31426bdc75c8b3fba1f8cd34b4d6633fcd052aae17e4301159b44aa98557135d278f12e644353b2def26541ba9a847fbb03c0fd34a88a19e3785ffbd680ba48d029d733a5c644e9dbfc6e58f0dac91a3216bce1e83b74fac7534c27d050772e9f2cb16fda2baf2bad762e96d1bc89cbfc99ed95c61d44c8a1eb8eab7723f632e68c40ec37b7c2b91f99d3eba173b10ddd4c8669c0e7cfe016bbbbebf6224bcc0ce2250412b3cc2b081ed7ad2db1c", "0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x3390d4c43a4df4721afdf29a8a4135dfaffbdafd0b25e91d14da161eee8b6e36"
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
  code: "0x340058f071e8376c2ecff219e1e6620deea8a3c7"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x401f25ff73769ed85bdb449a4347a4fd2678acfe"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 5 has no code at the block"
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
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274'
  is: '0xce6027984a42b101103a95d8d70b5d092034fe4a'
  says: the routing module sends this origin to 0xce6027984a42b101103a95d8d70b5d092034fe4a
  for:
  - notes
- id: route-step-3
  call: '0xce6027984a42b101103a95d8d70b5d092034fe4a'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274'
  is:
  - - '0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777'
    - '0xc44760cb390d802df4a65f35a2a8c21d09c1982f'
  - 1
  says: the module's tree includes 0xc44760cb390d802df4a65f35a2a8c21d09c1982f for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "187aa5777ffe62fc9165f8b53cb1b1abac2ccda1516dcbfdcae351557b538d81"
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five validators and threshold 3 are fixed in code; verify recovers three ECDSA signatures on an open Mailbox path, so three taking code locks transfers; unfixed third-party, route owners can switch."
  claims: "966a9776b573b0a6cbb9fcb37e8d323c5d8a1528ced7915ea7f731e7ec9f69de"
---

## What happens

This Hyperlane module passes messages from Mitosis only when three of its five fixed validators sign. Two contracts holding or paying out users' tokens rely on it. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x3390d4c43a4df4721afdf29a8a4135dfaffbdafd0b25e91d14da161eee8b6e36) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xaff06a0cdcd30965160709f8e56e9b0eb54b177a#code) accepts no message from Mitosis that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 124816 for recipient 0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 5 reach this module. 2 of them hold or pay out tokens and can't pass a message once these validators are gone. Each can change its module (2 by a setting of the owner's). The other 3 hold no tokens; 2 of them have no switch of their own. Rated HIGH by most of them (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,556,079.

- Route check: Routes naming it at the block: 0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a; xMorseCollateral 0xaff06a0cdcd30965160709f8e56e9b0eb54b177a. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: a line on the routes' teams dropped (#6034).

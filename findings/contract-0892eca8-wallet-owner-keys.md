---
id: contract-0892eca8-wallet-owner-keys
format: 2
title: "Wallet with 15 fixed ECDSA signers: forging three of their keys moves its funds"
status: candidate
severity: MEDIUM
justification: "Forging three of 15 fixed signer keys moves all funds; only the signers moving the funds to a new wallet fixes it."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 78275145
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have three signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop using this one."
evidence_level: bytecode
checks:
- id: "signers"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "getSigners()(address[])"
  is: ["0x72af848998ac5688aaa4634299e0a91bb687c41d", "0x95e10934c535f01071887dfcb2c497a5d1916bb6", "0xc54d3cbdbd6eb20e7cbde72b3ca4149eaeae0ffc", "0x6193c6d1d4b28704e23f9f3a972ad0ff715b4c5b", "0x9ef195705a8a13c2f9972745dac3ca7474ed7d02", "0xbd6b5be318f6f574d9726c23633ce9bb5d794487", "0xe3a58cebbc884d66ebee676797e2ed1303861f9d", "0x5851b599a1b96f964b694471a691dcd445a3e88b", "0xffba22e19d5d32756962eaa2e5e4a26e563ee9e4", "0x4901f7cec3b80ea67bff3907f78278ba6985973a", "0x4ac7dc69b0d8c3028d3228706947baca061b66e6", "0xd1b8e588604559b5da0e9050c3638a7a759c7a1c", "0xd5f2602f20cc56b4e301b8ca03649875993587dc", "0xeb36dbefae166a9334865fe63769f84f2d01a6dd", "0x0ce936b432fce5684420b8ed7d60fb6e2f4a8248"]
  says: "the wallet lists 15 signers"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "threshold"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "THRESHOLD()(uint256)"
  is: 3
  says: "three signatures are needed"
  for:
  - what
  - evidence-1
  - justification
- id: "dispatch"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "60806040526004361061007e575f3560e01c8063785ffb371161004d578063785ffb371461018b57806392e2d31b146101b557806394cf795e146101dd578063f54b5f6a14610207576100d3565b80631fcf5799146100d7578063248876ef146100ff5780633bb4d99e146101275780635d00bb121461014f576100d3565b366100d3573373ffffffffffffffffffffffffffffffffffffffff167fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c346040516100c99190612207565b60405180910390a2005b5f5ffd"
  says: "the dispatcher has exactly eight selectors; empty calldata logs a deposit, anything else reverts"
  for: [what, evidence-2, justification]
- id: "exact"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "7f000000000000000000000000000000000000000000000000000000000000000360ff168282905014"
  says: "a payment needs exactly as many signatures as the immutable threshold 3"
  for: [what, evidence-1]
- id: "ecrec"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "5b5f6001888888886040515f81526020016040526040516121679493929190613de6565b6020604051602081039080840390855afa"
  says: "each signature is recovered by a STATICCALL to the ecrecover precompile"
  for: [what, evidence-1]
- id: "match"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "5b6001805490508160ff161015611177578273ffffffffffffffffffffffffffffffffffffffff1660018260ff1681548110611089576110886127d4565b5b905f5260205f20015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff160361116457"
  says: "the recovered address is compared with each entry of the signer array at slot 1"
  for: [what, evidence-1]
- id: "twice"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "207369676e6564207477696365"
  says: "revert text ' signed twice': one signer cannot count twice"
  for: [evidence-1]
- id: "addw"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "60038590806001815401808255"
  says: "adding an authority pushes onto the array at slot 3, not the signer list"
  for: [evidence-2, notes]
- id: "remw"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "5b6003600160038054"
  says: "removing an authority works on the array at slot 3, not the signer list"
  for: [evidence-2, notes]
- id: "authcaller"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "5b5f5f90505f5f90505b6003805490508160ff161015610f4c573373ffffffffffffffffffffffffffffffffffffffff16"
  says: "the caller comparison walks the authority array at slot 3, not the signer list"
  for: [evidence-2, notes]
- id: "no-1271"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - what
  - evidence-1
- id: "no1271old"
  bytecode: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  has: "20c13b0b"
  absent: true
  says: "the legacy isValidSignature(bytes,bytes) selector is not in the code"
  for: [what, evidence-1]
- id: "no-owner"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "owner()"
  absent: true
  says: "the wallet has no owner function"
  for:
  - what
  - justification
- id: "no-upgrade"
  selector: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the wallet has no upgrade function"
  for:
  - what
  - justification
- id: "test-eth"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000988ba34c5d4c877828c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000330f7f01403f94edb1812b10000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000345544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041f8aab807867d553bd61bcfc699bb117410b3f693d50565f38fb045305050652b5d71bcbce042caf86f17a37965e5ee09cd34d16fb50c459c1792f34e2ffa0f611b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b932eca37b145035f8a699a51f3431ca948c09ef3efce0118bce6c1e9efb73021b3dcbc9b398ae5740f52bb425cee73f8df33be4ed6b1dd3b17520cfeeb5341c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad25c0d2d03963f17f889929e832b85e3e158538462ffa32672d190317b52cca74f1872ad207784ffb0d40959104005291a0c83d6db0ba51ca5f9e4121198c8d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x0892eca88e3967fe1148b982df1376a8c6367815":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x000000000000000000000000681ce2f439fdc80e70c1eea8b8a085dfb976d32a"
  is: "0x"
  says: "with three listed signers swapped for test keys, a payment of the whole 45,023.47 ETH to a new address, signed by those three keys, passes"
  for: [what, justification, action]
- id: "test-control"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000988ba34c5d4c877828c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000330f7f01403f94edb1812b10000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000345544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041f8aab807867d553bd61bcfc699bb117410b3f693d50565f38fb045305050652b5d71bcbce042caf86f17a37965e5ee09cd34d16fb50c459c1792f34e2ffa0f611b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b932eca37b145035f8a699a51f3431ca948c09ef3efce0118bce6c1e9efb73021b3dcbc9b398ae5740f52bb425cee73f8df33be4ed6b1dd3b17520cfeeb5341c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad25c0d2d03963f17f889929e832b85e3e158538462ffa32672d190317b52cca74f1872ad207784ffb0d40959104005291a0c83d6db0ba51ca5f9e4121198c8d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Signature no. 0 was not valid"
  says: "the same payment against the real signer list is refused: the test keys are not signers"
  for: [what, justification]
- id: "test-two"
  call: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  data: "0x92e2d31b00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000988ba34c5d4c877828c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000330f7f01403f94edb1812b10000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000345544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041f8aab807867d553bd61bcfc699bb117410b3f693d50565f38fb045305050652b5d71bcbce042caf86f17a37965e5ee09cd34d16fb50c459c1792f34e2ffa0f611b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b932eca37b145035f8a699a51f3431ca948c09ef3efce0118bce6c1e9efb73021b3dcbc9b398ae5740f52bb425cee73f8df33be4ed6b1dd3b17520cfeeb5341c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x0892eca88e3967fe1148b982df1376a8c6367815":
      stateDiff:
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7": "0x000000000000000000000000612b7be154a64292aae070aaa86fcd66ba218071"
        "0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8": "0x000000000000000000000000681ce2f439fdc80e70c1eea8b8a085dfb976d32a"
  reverts_with: "Number of provided signatures does not match threshold"
  says: "the same payment with two of the three test signatures is refused"
  for: [what, justification]
- id: "pay-tx"
  tx: "0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8"
  to: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  ok: true
  says: "a payment of LINK with three signatures succeeded"
  for:
  - evidence-3
  - action
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0892eca88e3967fe1148b982df1376a8c6367815"]
  is: "45023473106558836507276"
  says: "the wallet holds 45,023 ETH"
  for:
  - evidence-3
  - what
- id: "link"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0892eca88e3967fe1148b982df1376a8c6367815"]
  is: "985683162799778000000001"
  says: "the wallet holds 985,683 LINK"
  for:
  - evidence-3
- id: "from-multisig"
  logs: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x0000000000000000000000003d9256ad37128e9f47b34a82e06e981719477c18"]
  from: 26499331
  to: 26499331
  count: 1
  has: "0x468852b7ef16f49928c"
  says: "the wallet logged a deposit of 20,817.52 ETH from the multisig 0x3d9256ad"
  for:
  - whose
  - notes
- id: "multisig-empty"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3d9256ad37128e9f47b34a82e06e981719477c18"]
  is: 0
  says: "the multisig that funded the wallet holds no ETH at the block"
  for:
  - whose
  - notes
- id: "to-payout"
  logs: "0x0892eca88e3967fe1148b982df1376a8c6367815"
  topic: "0x6a8d791de51113f33daeab8c7fbbcbeca1cf9405d84e10cfd704204fe1133bb7"
  topics: [null, "0x0000000000000000000000000b0f7ebf967146566799229394171fc47f1a765a"]
  from: 26492217
  to: 26492217
  count: 3
  says: "the wallet logged three payments, of ETH, UNI and LINK, to the account 0x0b0f7ebf"
  for:
  - whose
  - notes
- id: "payout-nonce"
  nonce: "0x0b0f7ebf967146566799229394171fc47f1a765a"
  min: 100000
  says: "the account 0x0b0f7ebf has sent over 100,000 transactions"
  for:
  - whose
  - notes
- id: "sender-nonce"
  nonce: "0xe43554fe0605e3ba8243b2d0f0e63104e3cd1a98"
  is: 15
  says: "the account that deployed the wallet has sent 15 transactions: the deployment and 14 payments"
  for:
  - notes
sources:
- who: "skylenet:T-01a2a614-896c-768d-b15d-e7893fdaaeb2, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a614-896c-768d-b15d-e7893fdaaeb2, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 15 signers, threshold 3, eight selectors none writing slot 1, no ERC-1271; three test keys in the list pay out the whole ETH balance, two or the real list refuse"
  claims: "c593c3329b923ff349d28d80bcee380ed48c7d31e033ea5893dea0042081e40a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eight SSTOREs, none on the signer array; two CALLs, both after three signatures; test keys pay out everything; who holds the 15 keys is a question, so it stays a candidate"
  claims: "5af5386f5cea3a31de4e6b5dc12cd6b0b910b7fa41f9b92bf1eb79bee85fe432"
related:
- contract-0892eca8-fixed-signer
---

## What happens

This wallet pays ETH or tokens to any recipient once three of its 15 signers sign with ECDSA; it holds 45,023 ETH. No function changes the signers or the code, so forging three signer keys takes everything. The code never asks a signer's account, so a signer moving its own account stays forgeable.

## Evidence

- [Its code](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code) recovers each signature with ECDSA and needs exactly three from different listed signers, of 15; it never asks a signer's account.
- Its other [functions](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815#code) are views and nonce-blocking authorities; none rewrites the signers, and it has no owner or upgrade.
- The [wallet](https://etherscan.io/address/0x0892eca88e3967fe1148b982df1376a8c6367815) holds 45,023 ETH and 985,683 LINK, and its signers still sign [payments](https://etherscan.io/tx/0xc4f1135436da3d159f9d89b8efb39cabd5b5b7ce0799c1802b2208a630b0b5d8).

## Reviewer notes

### Mechanism

Unverified, read from bytecode and calls; the same eight-selector code as 0xd871c03d, with 15 signers and an immutable threshold of three. The payment 0x92e2d31b recovers each signature with the ecrecover precompile, wants exactly three, each a different entry of the signer array at slot 1, and sends ETH (token zero) or calls the token. ETH payments sign a text message without the token field. Whoever forges three signer keys from public keys exposed on chain moves every asset in one payment.

Rating, step 2: any three of the 15 signers can move the funds to a new wallet with one payment, before a quantum computer exists, and signers do act: 14 payments, three signatures each, since October 2026, the last under 48 hours before the block: a new deployment to move to, MEDIUM, as for 0xd871c03d. Not LOW: no setting replaces a signer. Who holds the 15 keys is not shown on chain: see Questions.

Whose money: deposits a custodian holds for customers who take them back through 0x0b0f7ebf, as the PQ-17 card reads its funding and payments: `users`.

### Checks

- Header facts at block 26,690,000 from the scaffold; value 45,023.47 ETH and 2 priced tokens.
- Test keys: three entries of slot 1's array set to test keys by stateDiff, no other override, 30M gas: a payment of the whole ETH balance to 0xbb signed by the three passes; against the real list it reverts at signature 0; with two signatures it reverts on the threshold.
- Selectors: the dispatcher matches 0xd871c03d's byte for byte; neither ERC-1271 selector, no owner() and no upgrade selector.
- Copies: Xatu's contract table, by init code hash and by code hash, to block 26,690,000: this address only; 0xd871c03d has its own (eight signers, threshold four).
- Ruled out: a signer change or upgrade: the code's eight SSTOREs write the nonce flags (slot 2, three) and the authority array (slot 3, five), never slot 1, and it has no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT.
- Ruled out: another way out for the funds: its two CALLs are the payment's ETH send and a token transfer(address,uint256), both after three signatures; it can't approve a spender.
- Ruled out: nonce blocking as protection (an authority burns single nonces and a forger picks another).
- Ruled out: the EIP-8151 effect: the PQ-17 card on this address carries it; this card is the quantum exposure alone.

### Questions

- Does one party hold the 15 signer keys? One account deployed the wallet and sent all 14 payments, which went only to 0x0b0f7ebf and 0xd871c03d, and no signer has sent or received a transaction. That shows one operation, not one key holder. If the signers are independent, moving the funds still takes any three of them.

### History

- 2026-12-24: filed as PQ-12 for #5013, modelled on 0xd871c03d's card; whose from the PQ-17 card's funding and payment checks.
- 2026-12-24: read by a second reader (#5053): the signer list and the ways out hold; who holds the keys is now a question.

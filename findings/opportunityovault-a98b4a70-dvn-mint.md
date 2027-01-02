---
id: opportunityovault-a98b4a70-dvn-mint
format: 2
title: "Forged bridge messages mint aguaUSDCgc without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  name: "OpportunityOVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f#code
  proxy_of:
  copies: 2
  family: '0xd6e4ce43e490df4f7586b2797768137b1df3a5ff83354e29e277f4db9c32652b'
  upgradeable:
  admin: "0x5c2affd48b26cb604c555b158eecaa4f8ed30093"
value:
  usd: 127
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  file: "lib/LayerZero-v2/packages/layerzero-v2/evm/oapp/contracts/oft/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "token()(address)"
  is: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "symbol()(string)"
  is: "aguaUSDCgc"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "totalSupply()(uint256)"
  is: 8581501170826293048084207
  says: "the supply here is 8,581,501 aguaUSDCgc"
  for: [evidence-3, notes]
- id: peer
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "peers(uint32)(bytes32)"
  args: [30390]
  is: "0x0000000000000000000000002abc42250154752273a4560e875c858623f83ecc"
  says: "a sender is set for Monad, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f", 30390]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Monad counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a98b4a70e17e55045cde4972b95bc2e8cec22a0f00000000000000000000000000000000000000000000000000000000000076b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Monad counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-c9ca319f
  call: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  fn: "quorum()(uint64)"
  is: 3
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"]
  is: "0x5c2affd48b26cb604c555b158eecaa4f8ed30093"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a98b4a70e17e55045cde4972b95bc2e8cec22a0f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5c2affd48b26cb604c555b158eecaa4f8ed30093"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a98b4a70e17e55045cde4972b95bc2e8cec22a0f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x5c2affd48b26cb604c555b158eecaa4f8ed30093"
  is: empty
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x5c2affd48b26cb604c555b158eecaa4f8ed30093"
  min: 0
  says: "transactions it has sent"
  for: [notes]
- id: redeem
  source: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  file: "src/OpportunityOVault.sol"
  line: 426
  has: "IERC20(ASSET).safeTransfer(receiver, assets);"
  says: "any holder redeems shares at once for the vault's asset, less a fee"
  for: [notes]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"]
  is: 119865901
  says: "the vault holds 119.87 USDC at the block, which is all a redemption could take then"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: deposit
  source: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  file: "src/OpportunityOVault.sol"
  line: 276
  has: "IERC20(ASSET).safeTransferFrom(msg.sender, address(this), assets);"
  says: "a deposit pulls USDC from the caller"
  for: [whose, notes]
- id: sent-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003063c5907faa10c01b242181aa689beb23d2bd65", "0x000000000000000000000000a98b4a70e17e55045cde4972b95bc2e8cec22a0f"]
  from: 25739909
  to: 25739909
  count: 1
  has: "0000000000000000000000000000000000000000000000000000048c1c77bdf4"
  says: "one deposit: 4,999,819.54 USDC from this account"
  for: [whose, notes]
- id: depositor-no-role
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x3063c5907faa10c01b242181aa689beb23d2bd65"]
  is: false
  says: "that account has no admin role here"
  for: [whose, notes]
- id: shares-out
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "totalSupply()(uint256)"
  is: 8581501170826293048084207
  says: "shares depositors hold, which the vault redeems in USDC"
  for: [whose, notes]
- id: admin-withdraw
  source: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  file: "src/OpportunityOVault.sol"
  lines: [479, 483]
  has: "function adminWithdraw( address token, uint256 amount, address receiver ) external onlyRole(ADMIN_ROLE) {"
  says: "an admin may move any token out of the vault"
  for: [notes]
- id: app-owner
  call: "0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f"
  fn: "owner()(address)"
  is: "0x5c2affd48b26cb604c555b158eecaa4f8ed30093"
  says: "that account owns this contract too"
  for: [what, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
- id: signed-monad
  call: "0x0000000000000000000000000000000000000001"
  data: "0xa0409eec9b5a6c5ffbc021d5d18c030d2aae64f35b5611d45c12622b4577c7f3000000000000000000000000000000000000000000000000000000000000001b2dd8790fcd975b9a0cd56c3c332decc53f260d72a0288f52d8ea67ac25b556c6354746dc88a445ac675a80599f568d1730029899f9130d59be22b08301ad5ca1"
  is: "0x0000000000000000000000005c2affd48b26cb604c555b158eecaa4f8ed30093"
  says: "the signature of this account's first Monad transaction recovers to it, so its public key is on chain"
  for: [what, justification, notes]
- id: signed-monad-tx
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0261d393e9156536281398ce7dd70cc333e28a58/key-signed/README.md"
  says: "the Monad transaction that signature is from, and how its hash is computed"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line, required verifiers and quorums, the delegate that switches them, the pinned fork run, and whose: transfers from non-owner accounts (deposit code for the vault), all re-read"
  claims: "9ff605cd8d046433cfade17299a8d6ecf47eed307c29d336bed3e40365a3b404"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recomputed the Monad tx's signing hash (type 2, chain id 143): 0xa0409eec\u2026; the tx hash matches and it recovers to 0x5c2affd4, as the ecrecover check returns; 15 Monad txs; front backed."
  claims: "b1d9c4629bb0970a3ca9ee7dbfd823af1e583d06bb989d07bd1fb6295d1d4b56"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-c9ca319f-dvn-ecdsa-signers, dvn-c9ca319f-rotate-signer-before-migrating]
---

## What happens

aguaUSDCgc is a LayerZero token, minted on messages from Monad. One counts once four verifiers sign it with ECDSA keys. With eight keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Monad through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 8,581,501 aguaUSDCgc. Before, the supply was 8,581,501.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Monad, that takes four required verifiers, no optional one: 0x373a6e5c, 0x38027580, 0x589dedbd, 0xc9ca319f. Together they need eight keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x5c2affd4, a plain account, sets the verifiers. It has sent none on Ethereum, but 15 on Monad from 26 August 2026 on, so its public key is public (signed-monad).

The token is a vault share. Any holder can redeem it at once for USDC the vault holds (redeemEarly, line 410), and the vault holds 119.87 at the block. Forged shares could take that, and what arrives there later. That redemption was not run.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 24,506 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,738,500: 0x5c2affd48b26cb604c555b158eecaa4f8ed30093
- Sourcify for 0xa98b4a70e17e55045cde4972b95bc2e8cec22a0f: verified, name OpportunityOVault
- value at block 26,738,500: 0.00 ETH + 1 priced token = $127
- `value.usd` is what the contract itself holds. The run minted 8,581,501 aguaUSDCgc; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- It is a vault: accounts with no role deposit USDC and redeem shares for it, so what it holds is read as the depositors' (`users`). An admin may move any token out (adminWithdraw), so the USDC here now is not tied to one depositor.
- Fewest keys: one. 0x5c2affd4 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: whose money it holds shown from a deposit and the code; the sentence on other routes dropped (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. Added admin-withdraw, which backs the admin sentence.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).

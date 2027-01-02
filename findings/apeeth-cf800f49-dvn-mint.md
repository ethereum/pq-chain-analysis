---
id: apeeth-cf800f49-dvn-mint
format: 2
title: "Forged bridge messages mint ApeETH without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens; MEDIUM while the Safe that switches verifiers also owns the redeeming router."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcf800f4948d16f23333508191b1b1591daf70438"
  name: "ApeETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcf800f4948d16f23333508191b1b1591daf70438#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xcf800f4948d16f23333508191b1b1591daf70438"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xcf800f4948d16f23333508191b1b1591daf70438"
  fn: "symbol()(string)"
  is: "ApeETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xcf800f4948d16f23333508191b1b1591daf70438"
  fn: "totalSupply()(uint256)"
  is: 5073880119936812
  says: "the supply here is 0.005074 ApeETH"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xcf800f4948d16f23333508191b1b1591daf70438"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000cf800f4948d16f23333508191b1b1591daf70438"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xcf800f4948d16f23333508191b1b1591daf70438", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000cf800f4948d16f23333508191b1b1591daf70438000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xcf800f4948d16f23333508191b1b1591daf70438"]
  is: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000cf800f4948d16f23333508191b1b1591daf70438000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000cf800f4948d16f23333508191b1b1591daf70438000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-threshold"
  call: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs 4 of its 7 owners"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0xcf800f4948d16f23333508191b1b1591daf70438"
  fn: "owner()(address)"
  is: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/MintersBelow27.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/routes.txt"
  says: "every chain with a peer set, the verifiers each needs and their keys, and who can switch them"
  for: [what, evidence-2, justification, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/lz2routes.py"
  says: "the script that read them"
  for: [notes]
- id: "peers-held"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/peers.md"
  says: "what each peer on another EVM chain holds of its token"
  for: [notes]
- id: "owners"
  call: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  fn: "getOwners()(address[])"
  is: ["0x9e565777b9fd8659d700806794939f329bae02cc", "0xd125c9222160c308edc5cf642573ca8a14d9d33c", "0xd898e921cc7c566f075235d2308a3468d8613c45", "0x74ed145adb104cf0c742b7d7df60240cd6239005", "0xe2d8761a2a87b06413e39d08c31b683cdd4df4a4", "0x6c447467fed500eea91309c0b0c302aa9763412d", "0xbd898bec87eb10898676e593c2dddd680b00f9f5"]
  says: "the Safe's seven owners"
  for: [what, evidence-2, notes]
- id: "owner-sent-1"
  nonce: "0x9e565777b9fd8659d700806794939f329bae02cc"
  min: 7
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner-sent-2"
  nonce: "0xd125c9222160c308edc5cf642573ca8a14d9d33c"
  min: 6
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner-sent-3"
  nonce: "0x74ed145adb104cf0c742b7d7df60240cd6239005"
  min: 33
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner-sent-4"
  nonce: "0xe2d8761a2a87b06413e39d08c31b683cdd4df4a4"
  min: 23
  says: "transactions it has sent"
  for: [what, notes]
- id: "router-of"
  call: "0xcf800f4948d16f23333508191b1b1591daf70438"
  fn: "oftRouter()(address)"
  is: "0x6c92ceeb09c83f1018d5bca81d933df3eeaed0a1"
  says: "the router that mints and burns ApeETH against the vault"
  for: [what, notes]
- id: "router-redeem"
  source: "0x6c92ceeb09c83f1018d5bca81d933df3eeaed0a1"
  file: "contracts/L1Oft4626Router.sol"
  lines: [112, 119]
  has: "vault.redeem(shares, receiver, address(this));"
  says: "redeem takes a holder's ApeETH and pays out the vault shares behind it"
  for: [what, notes]
- id: "router-shares"
  call: "0xc8a12b1db09ec5a43919906d94fa7eeaef1131d1"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6c92ceeb09c83f1018d5bca81d933df3eeaed0a1"]
  is: 79069700000000000000
  says: "the router keeps 79.0697 vault shares"
  for: [what, notes]
- id: "vault-wsteth"
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc8a12b1db09ec5a43919906d94fa7eeaef1131d1"]
  is: 79069700000000000000
  says: "the vault holds 79.0697 wstETH"
  for: [what, notes]
- id: "router-assets"
  call: "0xc8a12b1db09ec5a43919906d94fa7eeaef1131d1"
  fn: "convertToAssets(uint256)(uint256)"
  args: [79069700000000000000]
  is: 99097638531697151923
  says: "those shares are worth 99.098 stETH"
  for: [notes]
- id: "steth-feed"
  call: "0xcfe54b5cd566ab89272946f602d76ea879cab4a8"
  fn: "latestAnswer()(int256)"
  is: 153214830000
  says: "stETH at $1,532.15 on the feed of the price list"
  for: [notes]
- id: "router-owner"
  call: "0x6c92ceeb09c83f1018d5bca81d933df3eeaed0a1"
  fn: "owner()(address)"
  is: "0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4"
  says: "the router's owner is the Safe that switches the verifiers"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; 5 keys on Arbitrum or ApeChain, or 4 of 4-of-7 Safe (owners signed); switch passes from Safe, refused elsewhere; router holds 99.1 stETH, under $1M"
  claims: "a21a03582491802a5818060404d68809255f4a8a09e424c8f927e85cd9bf700f"
related: []
---

## What happens

This contract is the LayerZero bridge of ApeETH: it mints ApeETH when a message from Arbitrum or ApeChain says so. Five forged verifier keys are enough, or four owner keys of the Safe that can switch the verifiers first. Forged ApeETH can also be redeemed here for the stETH its router keeps.

## Evidence

- [Its code](https://etherscan.io/address/0xcf800f4948d16f23333508191b1b1591daf70438#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4) of 4 of 7 owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once three verifiers sign it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 0.005074 ApeETH, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains, Arbitrum and ApeChain (30312); each asks for the same three verifiers, five keys (routes). The run uses Arbitrum. Who can change it: 0x4e56652b, a Safe that needs 4 of 7 owners, sets the verifiers (switch; refused from another account). Five of its owners have sent transactions (owners, owner-sent-1 to -4), so four forged owner keys are fewer than a route's five.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,664 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4e56652bfd8aff364ecb9104526b5bc1fa0b18d4
- Sourcify for 0xcf800f4948d16f23333508191b1b1591daf70438: verified, name ApeETH
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30110 and 30312. Both peers burn and mint and hold no ApeETH (peers-held).
- Where forged ApeETH can go: this contract's router, 0x6c92ceeb (router-of), takes ApeETH from a holder and pays out the vault shares it keeps (router-redeem). It keeps 79.0697 shares of the vault 0xc8a12b1d (router-shares), each backed by one wstETH that vault holds (vault-wsteth), worth 99.098 stETH (router-assets), about $151,800 at the stETH feed (steth-feed). The vault's totalAssets counts only stETH it holds unwrapped, which is why it reads near zero. Under $1M, so `value.basis` stays held.
- The router's owner is 0x4e56652b, the same Safe that switches the verifiers (router-owner).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the Safe's four owner keys (#7194).
- 2027-01-02: MEDIUM kept, step 2: the team's own account switches the verifiers and controls the router that pays out the stETH (#7531, 8305243313).

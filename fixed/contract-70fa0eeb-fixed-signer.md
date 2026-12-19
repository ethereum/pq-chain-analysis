---
id: contract-70fa0eeb-fixed-signer
format: 2
title: This CoW-Euler inbox's signed orders stop if its owner's key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the beneficiary key takes real code; it can still pre-sign orders by a direct setPreSignature call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x70fa0eeb981f08760a4337da987f56313c9bb8ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Once the beneficiary's account takes real code, approve this inbox's orders with setPreSignature instead of a signature.
evidence_level: source
checks:
- id: ben
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  fn: BENEFICIARY()(address)
  is: "0xa22ecb74623f9b1e0f6527610ad918c17ac90146"
  says: BENEFICIARY() is 0xa22ecb74623f9b1e0f6527610ad918c17ac90146
  for:
  - what
  - whose
  - evidence-1
- id: op
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  fn: OPERATOR()(address)
  is: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: OPERATOR() is 0xa18c...a54b
  for:
  - what
- id: wrapper
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: CowEvcClosePositionWrapper.sol
  line: 30
  has: contract CowEvcClosePositionWrapper is CowEvcBaseWrapper, InboxFactory {
  says: the operator is CoW Protocol's verified Euler close-position wrapper, an inbox factory
  for:
  - what
- id: settle
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  fn: SETTLEMENT()(address)
  is: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  says: SETTLEMENT() is the CoW Protocol settlement contract
  for:
  - what
- id: sel1271
  selector: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  fn: isValidSignature(bytes32,bytes)
  says: the inbox answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
- id: prec
  bytecode: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  has: 6040830152606082015282805260015afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  has: 7f000000000000000000000000a22ecb74623f9b1e0f6527610ad918c17ac9014690911614
  says: the recovered address is compared with the immutable beneficiary
  for:
  - what
  - evidence-1
  - justification
  - action
- id: direct-ok
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  data: "0x686dc359000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a22ecb74623f9b1e0f6527610ad918c17ac901460000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa22ecb74623f9b1e0f6527610ad918c17ac90146"
  is: "0x"
  says: callTransfer runs for the beneficiary (a zero USDC transfer to itself)
  for:
  - whose
  - notes
- id: direct-no
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  data: "0x686dc359000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a22ecb74623f9b1e0f6527610ad918c17ac901460000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x8e4a23d6"
  says: callTransfer reverts with Unauthorized for another caller
  for:
  - notes
- id: ben-code
  code: "0xa22ecb74623f9b1e0f6527610ad918c17ac90146"
  is: empty
  says: the beneficiary's account has no code
  for:
  - evidence-2
  - action
- id: ben-nonce
  nonce: "0xa22ecb74623f9b1e0f6527610ad918c17ac90146"
  is: 31
  says: the beneficiary has sent 31 transactions
  for:
  - evidence-2
- id: factory
  call: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  fn: getInboxAddressAndDomainSeparator(address,address)(address,bytes32)
  args:
  - "0xa22ecb74623f9b1e0f6527610ad918c17ac90146"
  - "0xa22ecb74623f9b1e0f6527610ad918c17ac90144"
  is:
  - "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  - "0xa62cd184cb2ddddfeed325c039cfeda135af58035509cd4e8d035878a67edbac"
  says: the verified factory computes this inbox's address from its Inbox code, the beneficiary and a subaccount
  for:
  - what
  - evidence-1
- id: src-sig
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: Inbox.sol
  line: 130
  has: require(signer == BENEFICIARY, Unauthorized(signer));
  says: isValidSignature requires the recovered signer to be BENEFICIARY
  for:
  - what
  - evidence-1
  - justification
- id: src-presign
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: Inbox.sol
  line: 139
  has: require(msg.sender == BENEFICIARY, Unauthorized(msg.sender));
  says: setPreSignature requires the caller to be BENEFICIARY
  for:
  - justification
  - action
  - evidence-2
- id: presign-ok
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  data: "0xec6cb13f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000070fa0eeb981f08760a4337da987f56313c9bb8eaffffffff0000000000000000"
  from: "0xa22ecb74623f9b1e0f6527610ad918c17ac90146"
  is: "0x"
  says: setPreSignature runs for the beneficiary (pre-signing an order of this inbox on CoW settlement)
  for:
  - justification
  - action
  - evidence-2
- id: presign-no
  call: "0x70fa0eeb981f08760a4337da987f56313c9bb8ea"
  data: "0xec6cb13f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000070fa0eeb981f08760a4337da987f56313c9bb8eaffffffff0000000000000000"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x8e4a23d6"
  says: setPreSignature reverts with Unauthorized for another caller
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature needs the fixed beneficiary (Inbox.sol:130); setPreSignature (Inbox.sol:139) runs for it on the node; the factory computes this address"
  claims: "9b9cd7dcb352a98d5fa03547de119a823ef554bf880678b693c8fa7cd9632b13"
related: []
---

## What happens

This inbox holds one user's funds for CoW Protocol's Euler close-position wrapper. It accepts a CoW order signed by its beneficiary, an ECDSA key fixed in its code, or one the beneficiary pre-signs by a direct call. If that key's account takes real code, only the signed way stops.

## Evidence

- The inbox runs the [verified Inbox code](https://sourcify.dev/server/repo-ui/1/0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b) of its factory: isValidSignature requires the recovered signer to be the fixed beneficiary 0xa22e...0146.
- setPreSignature, the direct way to approve an order, runs for that [key](https://etherscan.io/address/0xa22ecb74623f9b1e0f6527610ad918c17ac90146) and reverts for others; the key has sent 31 transactions and is not real code.

## Reviewer notes

### Mechanism

A 3,079-byte inbox, deployed by CREATE2 from the verified factory's Inbox code (getInboxAddressAndDomainSeparator(beneficiary, 0xa22ecb74623f9b1e0f6527610ad918c17ac90144) returns this address), with immutables OPERATOR (the verified CowEvcClosePositionWrapper 0xa18c...a54b, an inbox factory), BENEFICIARY and SETTLEMENT (CoW 0x9008...ab41), plus the inbox and settlement domain separators. isValidSignature (0x1626ba7e) checks the order against the digest, recovers the signer through the precompile with all remaining gas and compares it with BENEFICIARY (PUSH32, SWAP1, SWAP2, AND, EQ). callTransfer and the other call functions (callApprove, callVaultRepay, setPreSignature) are gated by CALLER; callTransfer runs for BENEFICIARY and reverts Unauthorized (0x8e4a23d6) for others, so the beneficiary moves the inbox's tokens without a signature. setPreSignature (Inbox.sol line 139) lets the beneficiary pre-sign an order of the inbox on CoW settlement, the direct twin of the signed order (the source's second flow). The beneficiary has no setter: replacing it needs a new inbox.

### Checks

- eth_getCode at block 26,590,000: 3,079 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x70fa0eeb981f08760a4337da987f56313c9bb8ea: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path to the beneficiary's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
- 2026-12-10: pattern PQ-17 to PQ-19 on review: the beneficiary can pre-sign the same orders by a direct setPreSignature call (patterns.md, choosing step 3); evidence tied to the factory's verified Inbox source.

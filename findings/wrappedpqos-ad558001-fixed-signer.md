---
id: wrappedpqos-ad558001-fixed-signer
format: 2
title: "Bridged wPQOS never arrives if three of its five fixed attestors take real code"
status: confirmed
severity: CRITICAL
justification: "Users would lose the tokens they bridged: a mint needs three of five fixed attestors, and nothing replaces them."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad55800116817e3a0884b514bab508afd9e95142'
  name: WrappedPQOS
  code: verified
  code_url: https://etherscan.io/address/0xad55800116817e3a0884b514bab508afd9e95142#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: "Mint every open ticket and deploy a contract with fresh attestors before three of the five take real code."
evidence_level: source
checks:
- id: mirror
  source: "0xad55800116817e3a0884b514bab508afd9e95142"
  file: "src/WrappedPQOS.sol"
  lines: [7, 8]
  has: 'source of truth; this contract is a bounded mirror of it.'
  says: "the source calls the contract a mirror of the core on NEAR"
  for: [what, justification, notes]
- id: recover
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  lines:
  - 137
  - 150
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", digest)), v, r, s);
  says: signers are recovered with ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: collect
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  line: 217
  has: if (signer == address(0) || !isAttestor[signer]) continue;
  says: a recovered signer counts only if it is in the attestor set; anything else is skipped
  for:
  - evidence-1
  - justification
  - what
- id: threshold-count
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  lines:
  - 223
  - 225
  has: if (n >= threshold) {
  says: a ticket reaches TRUE only when the valid signer count meets the threshold
  for:
  - evidence-1
  - justification
  - what
- id: mint-revert
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  line: 164
  has: if (s != State.TRUE) revert NotTrue(s);
  says: mint reverts when the attestor threshold is not reached
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recipient
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  line: 168
  has: address to = address(uint160(uint256(t.recipient)));
  says: a mint takes its recipient from the ticket's recipient field
  for:
  - what
  - whose
- id: credit
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  line: 176
  has: balanceOf[to] += scaled;
  says: the minted tokens are credited to the recipient named in the ticket
  for:
  - what
  - whose
- id: mint-open
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  lines:
  - 153
  - 179
  has: function mint(Ticket calldata t, bytes[] calldata signatures) external returns (bytes32 routeId) {
  says: mint is external and takes no sender restriction; the recipient can send it
  for:
  - what
  - whose
- id: constructor
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  lines:
  - 81
  - 93
  has: isAttestor[_attestors[i]] = true;
  says: the constructor sets the attestor set once, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold-immutable
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  line: 38
  has: uint256 public immutable threshold;
  says: the threshold is immutable and set in the constructor
  for:
  - action
  - evidence-2
  - what
- id: attestor-decl
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  lines:
  - 36
  - 37
  has: mapping(address => bool) public isAttestor;
  says: the attestor set is the isAttestor mapping, declared fixed with no setter
  for:
  - what
- id: burn-own
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  lines:
  - 182
  - 197
  has: unchecked { balanceOf[msg.sender] = b - amount; }
  says: burn only reduces the caller's own balance and needs no signature
  for:
  - notes
- id: refute-direct
  source: '0xad55800116817e3a0884b514bab508afd9e95142'
  file: src/WrappedPQOS.sol
  line: 201
  has: if (!isAttestor[msg.sender]) revert NotAttestor(msg.sender);
  says: refute checks the direct caller against the attestor set, with no signature
  for:
  - notes
- id: threshold-call
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: threshold()(uint256)
  is: 3
  says: threshold() returns 3 at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: attestor-1
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: isAttestor(address)(bool)
  args:
  - '0xe0386919c5ed1e9fdd7a36f9420ed47a4e90e38f'
  is: true
  says: 0xe0386919c5ed1e9fdd7a36f9420ed47a4e90e38f is in the attestor set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
- id: attestor-2
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: isAttestor(address)(bool)
  args:
  - '0x667a7ab7c0d50c98f428bc2f69fb6d50a4c5417d'
  is: true
  says: 0x667a7ab7c0d50c98f428bc2f69fb6d50a4c5417d is in the attestor set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
- id: attestor-3
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: isAttestor(address)(bool)
  args:
  - '0x086b630d2bbcc9b9a40fd9b344844316011c2de7'
  is: true
  says: 0x086b630d2bbcc9b9a40fd9b344844316011c2de7 is in the attestor set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
- id: attestor-4
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: isAttestor(address)(bool)
  args:
  - '0xe041504bb7179776afb3e17f4d0f2e44d3b6872b'
  is: true
  says: 0xe041504bb7179776afb3e17f4d0f2e44d3b6872b is in the attestor set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
- id: attestor-5
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: isAttestor(address)(bool)
  args:
  - '0x029e4477b444a173543bbd5efd9f5daf29273f2e'
  is: true
  says: 0x029e4477b444a173543bbd5efd9f5daf29273f2e is in the attestor set at the block
  for:
  - evidence-2
  - evidence-3
  - justification
- id: attestor-code-1
  code: '0xe0386919c5ed1e9fdd7a36f9420ed47a4e90e38f'
  is: empty
  says: attestor account 0xe0386919c5ed1e9fdd7a36f9420ed47a4e90e38f has no code at the block
  for:
  - evidence-3
- id: attestor-code-2
  code: '0x667a7ab7c0d50c98f428bc2f69fb6d50a4c5417d'
  is: empty
  says: attestor account 0x667a7ab7c0d50c98f428bc2f69fb6d50a4c5417d has no code at the block
  for:
  - evidence-3
- id: attestor-code-3
  code: '0x086b630d2bbcc9b9a40fd9b344844316011c2de7'
  is: empty
  says: attestor account 0x086b630d2bbcc9b9a40fd9b344844316011c2de7 has no code at the block
  for:
  - evidence-3
- id: attestor-code-4
  code: '0xe041504bb7179776afb3e17f4d0f2e44d3b6872b'
  is: empty
  says: attestor account 0xe041504bb7179776afb3e17f4d0f2e44d3b6872b has no code at the block
  for:
  - evidence-3
- id: attestor-code-5
  code: '0x029e4477b444a173543bbd5efd9f5daf29273f2e'
  is: empty
  says: attestor account 0x029e4477b444a173543bbd5efd9f5daf29273f2e has no code at the block
  for:
  - evidence-3
- id: attestor-nonce-1
  nonce: '0xe0386919c5ed1e9fdd7a36f9420ed47a4e90e38f'
  is: 0
  says: attestor account 0xe0386919c5ed1e9fdd7a36f9420ed47a4e90e38f has never sent a transaction
  for:
  - notes
- id: attestor-nonce-2
  nonce: '0x667a7ab7c0d50c98f428bc2f69fb6d50a4c5417d'
  is: 0
  says: attestor account 0x667a7ab7c0d50c98f428bc2f69fb6d50a4c5417d has never sent a transaction
  for:
  - notes
- id: attestor-nonce-3
  nonce: '0x086b630d2bbcc9b9a40fd9b344844316011c2de7'
  is: 0
  says: attestor account 0x086b630d2bbcc9b9a40fd9b344844316011c2de7 has never sent a transaction
  for:
  - notes
- id: attestor-nonce-4
  nonce: '0xe041504bb7179776afb3e17f4d0f2e44d3b6872b'
  is: 0
  says: attestor account 0xe041504bb7179776afb3e17f4d0f2e44d3b6872b has never sent a transaction
  for:
  - notes
- id: attestor-nonce-5
  nonce: '0x029e4477b444a173543bbd5efd9f5daf29273f2e'
  is: 0
  says: attestor account 0x029e4477b444a173543bbd5efd9f5daf29273f2e has never sent a transaction
  for:
  - notes
- id: total-supply
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: totalSupply()(uint256)
  is: 509555500000000000
  says: the contract has minted 0.5095555 wPQOS by the block
  for:
  - evidence-3
- id: highest-nonce
  call: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: highestNonce()(uint64)
  is: 2
  says: two tickets have executed by the block
  for:
  - notes
- id: mint-tx
  tx: '0xf091c443f5fec4fe72e32bf9b89402232bdf595676f9820ad10a78886488f55b'
  to: '0xad55800116817e3a0884b514bab508afd9e95142'
  ok: true
  says: a real mint ticket at block 26,326,505 succeeded
  for:
  - notes
- id: minted-logs
  logs: '0xad55800116817e3a0884b514bab508afd9e95142'
  topic: '0xdebc53054e854167fcf68dbf40a03e21f232000e52f0f0ef84d2c4948a8c4f9e'
  from: 26325215
  to: 26326505
  count: 2
  says: two Minted events in blocks 26,325,215 to 26,326,505
  for:
  - notes
- id: deploy-tx
  tx: '0x506bca7a480cae9b3407aca6136ee2bcfbcd8dba44229503825e079ad00b9297'
  ok: true
  says: the deployment transaction at block 26,325,215 succeeded
  for:
  - notes
- id: no-1271
  selector: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no-upgrade
  selector: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo(address) selector
  for:
  - notes
- id: no-upgrade-call
  selector: '0xad55800116817e3a0884b514bab508afd9e95142'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall(address,bytes) selector
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns the address for empty code or a 7702 delegation; real code needs its own code to vouch
    in that transaction
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad558001, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WrappedPQOS (verified, not a proxy): mint pays a ticket only when 3 of 5 attestor ECDSA signatures
    recover to the fixed attestors set in the constructor (threshold 3, no setter, no upgrade). PQ-17 fixed-signer,
    INFORMATIONAL, liveness, unfixed: third-party, whose users: the recipient submits the ticket and cannot make
    an attestor vouch; if three attestors take real code, mint fails. All five attestors answer isAttestor true,
    have no code and nonce 0 at the block; totalSupply is 0.5095555 wPQOS. Author and refuter agree; no correction
    needed.'
- who: "skylenet:T-01a2bfcb-33d5-7071-bccc-293bab2bfbad, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source and checks settle ecrecover-only three-of-five attestors, constructor-only set, immutable threshold, no upgrade and 0.5095555 wPQOS minted."
  claims: "adb502c296cdc396d5b7dd372d31a1a3c0387d5490d498d9a96065356a221344"
related: []
---

## What happens

WrappedPQOS mints tokens bridged from NEAR to the user named in a ticket that three of five fixed attestors signed. If three attestors' accounts take real code, their signatures stop counting, no ticket passes, and nothing replaces them: tokens already bridged never arrive.

## Evidence

- [The verified source](https://etherscan.io/address/0xad55800116817e3a0884b514bab508afd9e95142#code) recovers each signer with ecrecover, counts only attestors, and needs three to mint.
- [The constructor](https://etherscan.io/address/0xad55800116817e3a0884b514bab508afd9e95142#code) sets the five attestors once and the threshold is immutable; no function replaces an attestor.
- [At the block](https://etherscan.io/address/0xad55800116817e3a0884b514bab508afd9e95142) the contract has minted 0.5095555 wPQOS and the five attestor accounts have no code.

## Reviewer notes

### Mechanism

mint (src/WrappedPQOS.sol lines 153-179) takes a Ticket and signatures, builds routeId = encodeTicket(t), and calls _collect (lines 211-231). _collect computes digest = ticketDigest(routeId), recovers each signature with _recover (lines 137-150: ecrecover only, EIP-191 prefixed, no ERC-1271), and skips any signer not in isAttestor (line 217). It sets ticketState TRUE when the unique attestor count reaches threshold (lines 223-225); mint reverts NotTrue(s) otherwise (line 164). On success it credits balanceOf[t.recipient] with t.amount / SCALE (lines 166-178). isAttestor is written only in the constructor loop (lines 88-92); threshold is immutable (line 38); no owner, no proxy, no upgrade selector. Creation tx 0x506bca7a…b9297 (block 26,325,215) decodes to five attestors (0xe038…e38f, 0x667a…417d, 0x086b…2de7, 0xe041…872b, 0x029e…3f2e), routeChainId 1, cap 12.5e18, threshold 3; each answers isAttestor true, has no code and nonce 0 at the block. Under EIP-8151 an attestor with real code returns no address and is skipped at line 217, so fewer than three counting attestors cannot reach TRUE. The amended vouch needs the attestor's own code to run in the transaction; the recipient who submits mint cannot make that happen. The contract's own comment (lines 4-15) calls it a bounded mirror of the core at unog.near, which is the source of truth. No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with real code: _recover calls ecrecover only (lines 137-150) and the runtime has no isValidSignature selector.
- Ruled out: a way to replace an attestor or upgrade: isAttestor is written only in the constructor (line 91), threshold is immutable (line 38), not a proxy, no owner or admin, no upgrade selectors.
- Ruled out: a mint without attestor signatures: mint needs _collect TRUE (line 164); burn only burns the caller's own balance (lines 182-197) and refute checks the direct caller (line 201), both without a signature.
- Ruled out: a closed path: totalSupply() is 509,555,500,000,000,000 (0.5095555 wPQOS), highestNonce() is 2, two Minted events (nonces 1, 2 at blocks 26,325,877 and 26,326,505), attestors have no code and nonce 0.
- Ruled out: an operator-only loss: the code credits the ticket's named recipient (lines 168, 176); the two real mints so far credit the deployer 0xcb5aa2f2…2179 (who holds all 0.5095555 wPQOS), but the recipient field is not restricted to the operator.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: INFORMATIONAL to CRITICAL: bridged tokens need the fixed attestors' signatures, and nothing replaces them (the census's rule on #6055, #6070).

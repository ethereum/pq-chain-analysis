---
id: daophin-ba98c7d6-rotate-signer-before-migrating
format: 2
title: DAOphin voucher claims stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  name: DAOphin
  code: verified
  code_url: https://etherscan.io/address/0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbebc24b3ee05eccb525e0304a1d726f5b396660f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: guard-claim
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  line: 79
  has: require(claim, "Claim is off");
  says: claimTokens runs only while claim is on
  for:
  - evidence-2
  - what
- id: hash
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  line: 94
  has: bytes32 hash = keccak256(abi.encodePacked(msg.sender, id, tokenAmount));
  says: the voucher signs the claimant, the token id and the amount
  for:
  - what
- id: call-verify
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  line: 95
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: the voucher must verify against the stored signer
  for:
  - evidence-1
  - what
- id: verify
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  line: 140
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the signer is checked by ECDSA recovery only, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  line: 97
  has: _mint(msg.sender, id, tokenAmount, "");
  says: a valid voucher mints tokens to the claimant
  for:
  - evidence-1
  - what
  - whose
- id: setsigner
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  lines:
  - 135
  - 137
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setclaim
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: DAOphin.sol
  lines:
  - 167
  - 169
  has: function setClaim(bool _state) public onlyOwner {
  says: the owner turns claims on or off
  for:
  - evidence-2
- id: ecdsa-version
  source: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.8.0)
  says: the ECDSA library is OpenZeppelin 4.8, which has no ERC-1271 branch
  for:
  - what
- id: signer
  call: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  fn: signer()(address)
  is: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  says: the stored signer key at the block
  for:
  - what
- id: signer-code
  code: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  is: empty
  says: the signer's account has no code at the block, so it still signs
  for:
  - what
- id: claim
  call: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  fn: claim()(bool)
  is: true
  says: claims are on at the block
  for:
  - evidence-2
  - what
- id: flags
  storage: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  slot: '0xe'
  is: 4295032833
  says: 'the packed flags at the block: listings allowed, sale off, claim on, refund off, airdrops still enabled
    (byte 2 matches claim())'
  for:
  - what
- id: maxpertx
  storage: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  slot: '0x13'
  is: 25
  says: maxPerTx is 25, so a claim of up to 24 tokens passes the amount guard
  for:
  - what
- id: owner
  call: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  fn: owner()(address)
  is: '0xbebc24b3ee05eccb525e0304a1d726f5b396660f'
  says: the owner who can replace the signer and turn claims on
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xbebc24b3ee05eccb525e0304a1d726f5b396660f'
  is: empty
  says: the owner is an account without code at the block, a key that can still call setSigner
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - what
- id: payaddr
  storage: '0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a'
  slot: '0xc'
  is: '0x000000000000000000000000a69b6935b0f38506b81224b4612d7ea49a4b0acc'
  says: the fee recipient at the block
  for:
  - evidence-2
- id: payaddr-code
  code: '0xa69b6935b0f38506b81224b4612d7ea49a4b0acc'
  is: empty
  says: the fee recipient is an EOA, so the fee transfer cannot revert
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba98c7d6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DAOphin voucher claims trust one stored ECDSA signer that only the owner (a codeless key) can replace
    with setSigner; PQ-17 INFORMATIONAL. Live: claim() is true and maxPerTx is 25 at block 26438999. Corrections:
    the author expected claims off; they are on. The card check found the redeem-now claim unbacked because the
    fee transfer to paymentAddress was not read; I added the refuter''s reads of slot 0xc (0xa69b...0acc) and its
    code (none), so the fee transfer cannot make a claim fail. Refuter agreed; card check accepted after the correction.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokens (DAOphin.sol:78-101) mints only if ECDSA.recover returns the stored signer (l.95, l.140), setSigner is onlyOwner (l.135); claim() true, signer and owner have no code at the block"
  claims: "45251c60c9c3dff9198a8b0038763f8181ad696bf5ca9a58b9e071c28ce425d9"
related: []
---

## What happens

DAOphin mints its token to a wallet holding a voucher signed with ECDSA by one stored signer key that the owner can replace. Claims are on at the block. If the signer's account takes real code, vouchers fail until the key is replaced. An EIP-7702 delegation keeps working.

## Evidence

- [claimTokens](https://etherscan.io/address/0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a#code) mints only if ECDSA recovers the stored signer from the voucher; setSigner lets the owner replace it.
- [claim](https://etherscan.io/address/0xba98c7d6b25309ff097e88d24400c0ebc4d68e3a#readContract) is true at the block, so vouchers can be redeemed now; the owner can also switch claims off with setClaim.

## Reviewer notes

### Mechanism

claimTokens (DAOphin.sol, lines 78-101) requires claim to be on (line 79), that the caller has not claimed id 1 (line 80), tokenAmount below maxPerTx (line 81) and a fee in msg.value (line 90). It hashes (msg.sender, id, tokenAmount) (line 94) and requires _verifySignature(signer, hash, voucher) (line 95), which compares signer with ECDSA.recover of the eth-signed hash (lines 139-141, OpenZeppelin ECDSA 4.8, no ERC-1271 branch). It then mints to the caller (line 97) and pays the fee to the payment address. signer is a storage variable (line 32) that setSigner (lines 135-137, onlyOwner) replaces; setClaim (lines 167-169) and setMaxTx (lines 151-153), both onlyOwner, set the other guards. The owner is the key that can rotate the signer and reopen claims.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSA.recover only (lines 139-141), OpenZeppelin ECDSA 4.8, no SignatureChecker; the runtime code has neither 1626ba7e nor 0b135d3f.
- Ruled out: a direct twin of the signed act: the signer has no plain-call path to authorise a claim; mintTokens is a paid public sale (lines 60-76, a different act on other terms) and airdropTokens is the owner's own mint (lines 103-110), which does not replace a path users take with the signer's voucher.
- Ruled out: a gas amount fixed in the code: the recovery is OpenZeppelin's ecrecover call with all gas forwarded.
- Ruled out: a signature others already relied on: a voucher is checked in the same call that uses it.
- Ruled out: an implementation used by proxies: the dossier lists no proxy, copy or dependent, and the address itself was called 24 times in the 90 days to the block.
- Ruled out: a closed claim path: claim() is true, maxPerTx (slot 0x13) is 25 and the signer 0x2f2a...9b64 has no code at the block. The fee recipient in slot 0xc, 0xa69b...0acc, has no code, so the fee transfer at line 99 cannot make a claim fail; claims ran in 2023 (808 recoveries of this signer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

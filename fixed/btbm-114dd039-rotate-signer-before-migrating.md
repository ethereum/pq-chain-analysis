---
id: btbm-114dd039-rotate-signer-before-migrating
format: 2
title: BTBM whitelist mint stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint refuses a key that takes real code; its live owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  name: BTBM
  code: verified
  code_url: https://etherscan.io/address/0x114dd039f2575468dfe8312e22b58aab9af8482b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedc49086a2ce64a3054141f7569c48b802d94cea'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the whitelist key with setWlAddress before its account takes real code, if the presale will run
  again.
evidence_level: source
checks:
- id: ecdsa
  source: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  file: contracts/BTBM.sol
  lines:
  - 94
  - 96
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with ECDSA and compared with the reference address, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  file: contracts/BTBM.sol
  line: 132
  has: if(!verifyAddressSigner(whitelistAddress, hashMessage(max,msg.sender), signature)) revert NotWL();
  says: the whitelist mint reverts unless the signature recovers to the stored whitelist address
  for:
  - evidence-1
  - what
- id: setter
  source: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  file: contracts/BTBM.sol
  lines:
  - 177
  - 180
  has: function setWlAddress(address _newAddress) external onlyOwner {
  says: the owner can replace the stored whitelist address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  fn: owner()(address)
  is: '0xedc49086a2ce64a3054141f7569c48b802d94cea'
  says: the owner who can call setWlAddress
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xedc49086a2ce64a3054141f7569c48b802d94cea'
  min: 42
  says: the owner account has sent transactions, so it is presumed live
  for:
  - action
  - justification
- id: key-slot
  storage: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000b4383955c070a2c49fefc940d4acade471cbce2b0100000a005800580fa0'
  says: the stored whitelist address is 0xb4383955c070a2c49fefc940d4acade471cbce2b (packed with the sale flags)
  for:
  - what
- id: key-code
  code: '0xb4383955c070a2c49fefc940d4acade471cbce2b'
  is: empty
  says: the whitelist key is a plain account with no code
  for:
  - what
- id: presale-off
  call: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  fn: presaleStarted()(bool)
  is: false
  says: the presale is off
  for:
  - what
- id: public-off
  call: '0x114dd039f2575468dfe8312e22b58aab9af8482b'
  fn: publicStarted()(bool)
  is: false
  says: the public sale is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-114dd039, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BTBM whitelist mint stops if its signing key''s account takes real code. BTBM''s whitelist mint needs
    a signature from one stored whitelist key, a plain account today. If that account takes real code, its signatures
    stop counting; an EIP-7702 delegation keeps working. Both sales are off now; the owner can reopen them and replace
    the key. Replace the whitelist key with setWlAddress before its account takes real code, if the presale will
    run INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

BTBM's whitelist mint needs a signature from one stored whitelist key, a plain account today. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Both sales are off now; the owner can reopen them and replace the key.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x114dd039f2575468dfe8312e22b58aab9af8482b#code) checks the signature against the stored whitelist key and reverts otherwise.
- [setWlAddress](https://etherscan.io/address/0x114dd039f2575468dfe8312e22b58aab9af8482b#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

whitelistMint (BTBM.sol line 129) calls verifyAddressSigner(whitelistAddress, hashMessage(max, msg.sender), signature) (line 132); that recovers the signer with ECDSA (lines 94-96) and compares it with the stored whitelistAddress, reverting NotWL on a mismatch. The key sits in storage slot 11 (0xB438...cE2b, an account with no code) and setWlAddress (lines 177-180) lets the owner replace it. The owner is 0xedc4...cEa, an account with no code that has sent 42 transactions. Under EIP-8151 an account holding real code is not recovered, so a key that moved to real code would be refused until the owner replaced it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner (lines 89-99) has none.
- Ruled out: a path through which the key's signature is checked elsewhere or later: only whitelistMint reads whitelistAddress.
- Ruled out: a direct path to the same allocation: publicMint needs no signature but is a separate sale with its own cap, and it is off at the block like the presale.
- Ruled out: a call with a fixed gas amount: the recovery is inside the library's ecrecover call (no gas stipend set in this contract), so nothing here breaks without a migration.
- Ruled out: who holds the whitelist key is not shown by any read; the action therefore names the owner's setter only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

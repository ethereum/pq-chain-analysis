---
id: reunitpresale-52dd1724-rotate-signer-before-migrating
format: 2
title: Dormant presale's whitelist signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner can replace it. No signer is set today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  name: reunitPresale
  code: verified
  code_url: https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code
  copies: 2
  family: e40bde5c15acc0e9fb4d3dfcb4a499ae
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with updateDAOSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: whitelist
  source: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  file: presale.sol
  line: 47
  has: return REUNIT_DAO       ==  messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signer REUNIT_DAO
  for:
  - evidence-1
  - justification
  - what
- id: buy-gate
  source: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  file: presale.sol
  line: 62
  has: require(isWhitelisted(signature), "You are not whitelisted");
  says: buyPresale requires the whitelist signature
  for:
  - evidence-1
  - what
- id: open-gate
  source: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  file: presale.sol
  line: 61
  has: require(PRESALE_OPEN == 1, "The presale is closed");
  says: buyPresale requires the sale to be open
  for:
  - what
- id: rotate
  source: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  file: presale.sol
  lines:
  - 55
  - 58
  has: REUNIT_DAO  =   DAOSigner;
  says: updateDAOSigner lets the owner replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oz-zero
  source: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.8.1/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: a recovery that gives the zero address is an error, so an unset signer matches no signature
  for:
  - what
- id: signer-zero
  storage: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  slot: '0x0'
  is: 0
  says: the signer REUNIT_DAO is unset
  for:
  - evidence-3
  - justification
  - what
- id: owner-slot
  storage: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  slot: '0x1'
  is: '0x290313288e7f1bf260e2e7d2a9f05af5fc42c6bc'
  says: the owner is 0x2903…c6bc
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x290313288e7f1bf260e2e7d2a9f05af5fc42c6bc'
  is: empty
  says: the owner is a plain address with no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x290313288e7f1bf260e2e7d2a9f05af5fc42c6bc'
  is: 32
  says: the owner has sent 32 transactions
  for:
  - action
  - evidence-2
- id: deposits-zero
  storage: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  slot: '0x8'
  is: 0
  says: the deposit total DEPOSITS is zero
  for:
  - evidence-3
- id: open-zero
  storage: '0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc'
  slot: '0x9'
  is: 0
  says: 'the sale flag PRESALE_OPEN is zero: the sale is closed'
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-52dd1724, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: reunit presale: buyPresale takes a deposit only with a whitelist signature recovered (OpenZeppelin
    ECDSA) to the stored signer, no ERC-1271; the owner (a live account without code) sets the signer. Dormant at
    the block (no signer, sale off, nothing deposited, holds nothing), and the owner can reopen it. A migration
    notice: INFORMATIONAL PQ-17 (was LOW). No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhitelisted (presale.sol:47) checks the stored REUNIT_DAO, buyPresale requires it (61-62), updateDAOSigner (55-58) lets live owner 0x2903 (nonce 32) rotate; slots 0, 8, 9 read zero"
  claims: "c8f4bd80a423ae60fe47f044e00fd0e13f59d35aee7699a40fc1f2b00e5585a6"
related: []
---

## What happens

This presale takes stablecoin deposits only with a whitelist signature from one stored signer, which the owner can replace. It is dormant: no signer is set and the sale is closed. A signer whose account takes real code would stop counting; an EIP-7702 delegation still works.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code) compares the ECDSA-recovered address with the stored signer; buyPresale requires it.
- [updateDAOSigner](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code) lets the owner, a plain address that has sent 32 transactions, replace the signer.
- In the [contract](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc), the signer, the sale flag and the deposit total are all zero.

## Reviewer notes

### Mechanism

buyPresale (lines 60-76) requires PRESALE_OPEN == 1 and isWhitelisted(signature). isWhitelisted (lines 45-48) hashes msg.sender, wraps it as an eth_sign message, recovers it with OpenZeppelin ECDSA 4.8.1 and compares the result with REUNIT_DAO (slot 0). updateDAOSigner (lines 55-58) lets OWNER (slot 1) write REUNIT_DAO; setLock (lines 84-90) lets OWNER open or close the sale. At the block REUNIT_DAO is zero, and ECDSA.recover reverts when the recovered address is zero, so no signature passes; PRESALE_OPEN, CLAIM_OPEN and DEPOSITS are zero. OWNER is 0x2903…c6bc, a plain address with nonce 32, so a live key can set a signer and open the sale. Once a signer is set, an account of that signer with real code would make every purchase fail until the owner sets another key. The owner's own functions are direct calls with no signature, and claimReuni needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: isWhitelisted only compares the recovered address with slot 0 (lines 45-48).
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover inside OpenZeppelin ECDSA, which forwards all gas; no fixed amount.
- Ruled out: a path closed for good: the signer is unset and the sale closed, but the owner 0x2903…c6bc is a plain address that has sent 32 transactions and can call updateDAOSigner and setLock.
- Ruled out: a signature-only exit: claimReuni and withdrawToTreasury use no signature.
- Ruled out: other addresses running this code: none listed in the dossier and none read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

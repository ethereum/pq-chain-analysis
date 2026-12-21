---
id: waifuhousedao-d21adf8b-rotate-signer-before-migrating
format: 2
title: Waifu House DAO mint signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  name: WaifuHouseDAO
  code: verified
  code_url: https://etherscan.io/address/0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73#code
  copies: 1
  upgradeable: 'no'
  admin: '0x075b3cbfade5c35958126d59cf3c065081dce8c4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/Blimpie/Signed.sol
  line: 32
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/Blimpie/Signed.sol
  lines:
  - 35
  - 42
  has: return extracted == _signer;
  says: the recovered address must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/WaifuHouse/WaifuHouseDAOCore.sol
  lines:
  - 168
  - 170
  has: verifySignature( quantity.toString(), signature );
  says: mint checks the signature when one is given
  for:
  - evidence-1
  - what
- id: access
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/WaifuHouse/WaifuHouseDAOCore.sol
  lines:
  - 171
  - 174
  has: require( accessList[ msg.sender ] >= quantity, "Verificaton failed" );
  says: without a signature, mint draws on the caller's access list allowance
  for:
  - what
- id: setaccess
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/WaifuHouse/WaifuHouseDAOCore.sol
  line: 242
  has: function setAccessList(address[] calldata accounts, uint[] calldata quantities ) external onlyDelegates{
  says: delegates set the access list
  for:
  - what
- id: delegate
  call: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  fn: isDelegate(address)(bool)
  args:
  - '0x075b3cbfade5c35958126d59cf3c065081dce8c4'
  from: '0x075b3cbfade5c35958126d59cf3c065081dce8c4'
  is: true
  says: the owner is a delegate
  for:
  - what
- id: setter
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/Blimpie/Signed.sol
  lines:
  - 22
  - 24
  has: function setSigner( address signer ) external onlyOwner{ _signer = signer; }
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  fn: owner()(address)
  is: '0x075b3cbfade5c35958126d59cf3c065081dce8c4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x075b3cbfade5c35958126d59cf3c065081dce8c4'
  is: empty
  says: the owner is an account without code, not a dead address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  slot: 3
  is: '0x000000000000000000000000e85ba71d6f97c5aeec4e0cf62ede59eaadf88738'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0xe85ba71d6f97c5aeec4e0cf62ede59eaadf88738'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: open
  call: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  fn: mint(uint256,uint256,bytes)()
  args:
  - 0
  - 1
  - 0x
  from: '0xe85ba71d6f97c5aeec4e0cf62ede59eaadf88738'
  reverts_with: Not enough ETH sent
  says: a mint passes the start-time and supply checks and stops only at the payment, so the sale is open
  for:
  - what
- id: payees
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/WaifuHouse/WaifuHouseDAOCore.sol
  lines:
  - 57
  - 68
  has: PaymentSplitterMod( addressList, shareList )
  says: mint payments are split between two payees fixed at deployment
  for:
  - whose
- id: release
  source: '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  file: contracts/Blimpie/PaymentSplitterMod.sol
  lines:
  - 105
  - 123
  has: Address.sendValue(account, payment);
  says: release pays a payee its share
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d21adf8b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WaifuHouseDAO: the sale is open (458 of 6,999), a signed mint checks ECDSA only against the stored
    signer (slot 3), no ERC-1271 path; delegates also mint by access list or mintTo, and the owner, a live account,
    can replace the signer with setSigner. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-17). whose operator backed (payees fixed at deployment). Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f45d039441a3efc419fd1ab982639b7b6c987b8e63f28d22a37c67ccdcf508bd"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mint recovers ECDSA against the stored signer (slot 3, an account with no code), the sale is open at 458 of 6999, and the owner, a live account, can setSigner first."
  claims: "f45d039441a3efc419fd1ab982639b7b6c987b8e63f28d22a37c67ccdcf508bd"
related: []
---

## What happens

This open NFT sale lets a buyer mint with a signature from one stored signer key, checked with ECDSA. If that key's account moves to real code, signed mints fail; an EIP-7702 delegation keeps working. The owner can set a new signer, and delegates can allow buyers through an access list.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd21adf8b2b7de80d8672df8c87b7b126a19e4d73#code), mint recovers the signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x075b3cbfade5c35958126d59cf3c065081dce8c4), an account without code, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

mint (WaifuHouseDAOCore.sol, lines 156-179) takes a payment and, when a signature is given, calls verifySignature (Signed.sol, lines 39-42): it hashes this contract, the caller, the quantity and a stored secret, recovers the signer with OpenZeppelin ECDSA (toEthSignedMessageHash then recover, line 32) and requires it to equal _signer (line 36). Without a signature, mint draws on accessList, which delegates set with setAccessList (line 242); delegates can also mint directly with mintTo. setSigner (line 22) is onlyOwner. At the block _signer (slot 3) is 0xe85ba71d6f97c5aeec4e0cf62ede59eaadf88738, an account with no code; the owner is an account with no code that is also a delegate; group 0 has minted 458 of 6999 and a mint call reverts only at the payment check, so the sale is open. Mint payments are split between two payees set in the constructor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (Signed.sol, lines 31-42).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls Solidity ecrecover, which forwards all gas (ECDSA.sol, line 170).
- Ruled out: an unused address: the contract was called 7 times in the 90 days to the block and is not a proxy implementation.
- Ruled out: a closed sale: a mint call at the block reverts at the payment check, after the start-time and supply checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

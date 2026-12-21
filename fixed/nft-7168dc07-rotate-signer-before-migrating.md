---
id: nft-7168dc07-rotate-signer-before-migrating
format: 2
title: NFT mint stops if the team's signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  name: nft
  code: verified
  code_url: https://etherscan.io/address/0x7168dc07a5104bb5dc11bba3042eedb44367769a#code
  copies: 2
  family: f067eabc8570942fc4261f809183d0c8
  upgradeable: 'no'
  admin: '0xeeb4800242e590c801e4dcde481bbc2f481ba53d'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with changeDummy before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  file: Cyclops_Monkey_Club.sol
  line: 1162
  has: return dummy == ecrecover(
  says: the signature is accepted only if ecrecover returns the stored dummy key
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  file: Cyclops_Monkey_Club.sol
  lines:
  - 1147
  - 1166
  has: function mint(uint256 number, uint8 _v, bytes32 _r, bytes32 _s) onlyValidAccess(_v, _r, _s) public payable
    {
  says: mint requires the signature check through onlyValidAccess
  for:
  - evidence-1
  - what
- id: team-key
  source: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  file: Cyclops_Monkey_Club.sol
  lines:
  - 1097
  - 1098
  has: //dummy address that we use to sign the mint transaction to make sure it is valid
  says: the source says the team itself signs with the dummy key
  for:
  - action
  - what
- id: dummy-slot
  storage: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  slot: '0x13'
  is: '0x00000000000000000000000080e4929c869102140e69550bbecc20bed61b080c'
  says: the stored signing key (slot 19) at the block
  for:
  - what
- id: dummy-code
  code: '0x80e4929c869102140e69550bbecc20bed61b080c'
  is: empty
  says: the signing key's account has no code today
  for:
  - notes
- id: dummy-nonce
  nonce: '0x80e4929c869102140e69550bbecc20bed61b080c'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: rotate
  source: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  file: Cyclops_Monkey_Club.sol
  lines:
  - 1240
  - 1241
  has: dummy = _dummy;
  says: changeDummy, onlyOwner, replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  fn: owner()(address)
  is: '0xeeb4800242e590c801e4dcde481bbc2f481ba53d'
  says: the owner that can call changeDummy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xeeb4800242e590c801e4dcde481bbc2f481ba53d'
  is: 268
  says: the owner is an account that has sent 268 transactions
  for:
  - action
  - justification
- id: state
  call: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  fn: saleState()(uint8)
  is: '1'
  says: the sale is in Presale, so mint is open
  for:
  - what
- id: launch
  storage: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000061ae2285'
  says: presaleLaunchTime is 1638801029, 2021-12-06
  for:
  - what
- id: supply
  call: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  fn: totalSupply()(uint256)
  is: '2'
  says: 2 tokens are minted
  for:
  - what
- id: retrieve
  source: '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  file: Cyclops_Monkey_Club.sol
  lines:
  - 1255
  - 1260
  has: _withdraw(payable(msg.sender), accountBalance());
  says: the owner takes the sale proceeds, so the money at stake is the operator's
  for:
  - whose
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7168dc07a5104bb5dc11bba3042eedb44367769a'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7168dc07, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cyclops Monkey Club NFT (verified): mint accepts only an ECDSA signature from the stored key (slot
    19, no code, never sent a tx); presale open, 2 of 10,000 minted, both owner reserves. The live owner (268 txs)
    can replace the key with changeDummy. Project empty: only the collection name. PQ-17, INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Cyclops Monkey Club NFT (verified): mint accepts only an ECDSA signature from the stored key (slot 19, no code, never sent a tx); presale open, 2 of 10,000 minted, both owner reserves. The live own..."
  claims: "4cdd009edc7c5bf96a3346e509ed0c10b48175794aeccfa5ce2cfca7fcfd63fc"
related: []
---

## What happens

This NFT sale lets a buyer mint only with an ECDSA signature from a stored key the team keeps. Its presale has been open since December 2021, with 2 tokens minted. If that key's account moves to real code, every mint fails; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x7168dc07a5104bb5dc11bba3042eedb44367769a#code) requires the recovered signer to equal the stored key, and mint requires that check.
- [changeDummy](https://etherscan.io/address/0x7168dc07a5104bb5dc11bba3042eedb44367769a#code) lets the owner replace the signing key.

## Reviewer notes

### Mechanism

mint (line 1166) carries the onlyValidAccess modifier (line 1147), which calls isValidAccessMessage(msg.sender, v, r, s). That function hashes the contract address and the caller, applies the Ethereum signed-message prefix and requires ecrecover to return the stored dummy address (line 1162), with no ERC-1271 or code-size branch. dummy is set at deployment to 0x80e4929c869102140e69550bbecc20bed61b080c (line 1098, slot 19 at the block) and can be replaced by the owner through changeDummy (lines 1240-1241, onlyOwner). The owner is the EOA 0xeeb4800242e590c801e4dcde481bbc2f481ba53d, which has sent 268 transactions. Under EIP-8151, if the dummy account takes real code, ecrecover returns nothing, the comparison fails and every mint reverts with 'Invalid Signature'. At the block saleState_ is Presale (slot 22 = 1), opened at 1638801029 (2021-12-06), numberOfTotalTokens is 2 of maxTotalTokens 10,000. Sale proceeds stay in the contract until the owner calls retrieveFunds; it holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-size path for a signer with code: isValidAccessMessage (lines 1160-1163) has none.
- Ruled out: A closed path: the sale is in Presale (slot 22 = 1), only 2 of 10,000 tokens are minted and the presale cap (1,000) is not reached, so the signed mint is open at the block.
- Ruled out: A direct path for buyers: none; reservedMintCreator mints without a signature but is onlyOwner and mints to the owner.
- Ruled out: Key state: the signing key 0x80e4929c869102140e69550bbecc20bed61b080c has no code and has sent no transaction (nonce 0), so it is presumed live; it is not a contract today.
- Ruled out: A rated issue: the recovery is a plain ecrecover with all gas forwarded, and no signature is rechecked later; nothing breaks under the change unless the key holder migrates.
- Ruled out: Copies: the row names one other address running this code, which the dossier does not list; I did not look it up.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

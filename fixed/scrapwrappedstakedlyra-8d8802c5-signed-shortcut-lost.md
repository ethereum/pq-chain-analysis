---
id: scrapwrappedstakedlyra-8d8802c5-signed-shortcut-lost
format: 2
title: Scrap.sh wsLYRA holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  name: ScrapWrappedStakedLyra
  code: verified
  code_url: https://etherscan.io/address/0x8d8802c567e70ccadaf730263aecc60a91ac163d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc83294e77fa5be4816c0c5cad14a779d22e277a8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse-zero
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit refuses an empty recovery and requires the signer to be the named holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit checks the deadline before recovering the signer; no pause or owner flag guards it
  for:
  - notes
- id: approve-fn
  selector: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  fn: approve(address,uint256)
  says: the code has the ERC-20 approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  lines:
  - 68
  - 70
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: vault-decl
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  line: 834
  has: contract ScrapWrappedStakedLyra is Errors, ReentrancyGuard, Owned, ERC4626 {
  says: the contract is an ERC-4626 vault
  for:
  - what
- id: deposit-pulls
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  lines:
  - 1023
  - 1025
  has: asset.safeTransferFrom(msg.sender, address(this), assets); _mint(receiver, shares);
  says: deposit pulls the asset from the caller and mints shares to the receiver
  for:
  - what
  - whose
- id: asset
  call: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  fn: asset()(address)
  is: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  says: the vault's asset is the stkLYRA token
  for:
  - evidence-3
  - what
- id: stklyra-balance
  call: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  is: 767568821905940
  says: the vault holds stkLYRA at the block
  for:
  - evidence-3
  - whose
- id: supply
  call: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  fn: totalSupply()(uint256)
  is: 763091412160446
  says: wsLYRA shares are outstanding at the block
  for:
  - evidence-3
  - whose
- id: symbol
  call: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  fn: symbol()(string)
  is: wsLYRA
  says: the vault's share token symbol is wsLYRA
  for:
  - evidence-3
  - what
- id: owner-fee
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  lines:
  - 908
  - 913
  has: 'liquidityFee = _liquidityFee > MAX_FEE ? MAX_FEE : _liquidityFee;'
  says: the owner-only fee setter changes only liquidityFee
  for:
  - notes
- id: owner-provider
  source: '0x8d8802c567e70ccadaf730263aecc60a91ac163d'
  file: ScrapWrappedStakedLyra.sol
  lines:
  - 920
  - 928
  has: liquidityProvider = _liquidityProvider;
  says: the owner-only provider setter changes only liquidityProvider
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8d8802c5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ScrapWrappedStakedLyra: permit recovers with ecrecover and requires the signer to equal the holder
    (ScrapWrappedStakedLyra.sol 130, 154), while approve sets the caller''s allowance directly (68-70). No ERC-1271
    selector; supply is 763,091,412,160,446 wsLYRA and the vault holds 767,568,821,905,940 stkLYRA. Re-rated LOW
    to INFORMATIONAL (PQ-19): only permit stops when a holder''s account takes real code; direct approve remains.
    Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: wsLYRA permit recovers with ecrecover and requires the signer to equal the holder; approve sets the caller's allowance directly; no ERC-1271 selector is present and the vault holds stkLYRA with shares outstanding."
  claims: "4cd9186afaa2ad6acde7d40c419119e007d5fd8c80ae87e740e10eac7890c94e"
related: []
---

## What happens

Scrap.sh Wrapped Staked LYRA is an ERC-4626 vault that mints wsLYRA shares for deposited staked LYRA. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8d8802c567e70ccadaf730263aecc60a91ac163d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8d8802c567e70ccadaf730263aecc60a91ac163d#code) sets the caller's own allowance without a signature.
- [The vault](https://etherscan.io/address/0x8d8802c567e70ccadaf730263aecc60a91ac163d#code) holds staked LYRA and has wsLYRA shares outstanding at the block.

## Reviewer notes

### Mechanism

permit (ScrapWrappedStakedLyra.sol 116-160) checks the deadline (125), builds the EIP-712 Permit digest with the holder's nonce (130-152), recovers the signer with ecrecover (130), requires recoveredAddress != address(0) && recoveredAddress == owner (154), then sets allowance[recoveredAddress][spender] = value (156). approve (68-74) sets allowance[msg.sender][spender] = amount with no signature. The contract is a Solmate ERC-4626 vault (834) that mints wsLYRA shares for stkLYRA deposited (1012-1025). ecrecover at line 130 is the source's only recovery; neither ERC-1271 selector is in the runtime code, so a holder with real code has no other signature path. permit is checked and used in the same call, so nothing re-checks it later; Solidity forwards the remaining gas to the precompile and the dossier lists no replay. permit has no pause or owner flag; the owner setters only change liquidityFee and liquidityProvider (908-928).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither isValidSignature selector is in the runtime code and permit's check is ecrecover == owner (154).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with the remaining gas, and the dossier lists no replay, so nothing here fails with nobody migrating.
- Ruled out: a signature another party holds and the contract re-checks later: permit is checked and used in the same call.
- Ruled out: a stored signer key: the recovered address is compared with the owner argument of the call, the holder named in it, not a stored key or constant.
- Ruled out: another signed function: ecrecover at line 130 is the source's only recovery, read in the full verified source.
- Ruled out: an unused address: totalSupply() is nonzero and the vault holds stkLYRA at the block, so this vault is in use here.
- Ruled out: other copies or proxies: the dossier lists none and the scaffold found no proxy; this address runs its own code alone.
- Ruled out: value in priced terms: the tool reads $0 (no ETH and no priced tokens); what the vault holds is the unpriced stkLYRA of its depositors.
- Ruled out: a closed path: permit is unconditional (no pause or owner flag), and the owner setters only change the fee and the liquidity provider.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

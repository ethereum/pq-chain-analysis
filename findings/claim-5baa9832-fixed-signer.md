---
id: claim-5baa9832-fixed-signer
format: 2
title: Vesting claims stop if their fixed signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, beneficiaries lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x5baa9832a16dff1b02e7d557649638e46934196b#code
  copies: 1
  admin: '0x060918a75a405c2981fa504b1bdbc611c6036fb1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with another signer before the signer key's account moves to real code.
evidence_level: source
checks:
- id: immut
  source: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  file: contracts/Claim/Claim.sol
  line: 66
  has: address private immutable __signer;
  says: the signer is an immutable value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  file: contracts/Claim/Claim.sol
  lines:
  - 213
  - 215
  has: if (_recover(walletAllocation, signature) != __signer) {
  says: claim reverts unless the recovered address is the signer
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  file: contracts/Claim/Claim.sol
  line: 197
  has: return ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - what
- id: nosetter
  source: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  file: contracts/Claim/Claim.sol
  line: 80
  has: __signer = signer_;
  says: the signer is written only in the constructor
  for:
  - action
  - what
- id: claimto
  source: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  file: contracts/Claim/Claim.sol
  line: 228
  has: token.safeTransfer(walletAllocation.wallet, claimableAmount);
  says: claims pay the beneficiary wallets
  for:
  - what
  - whose
- id: signerbc
  bytecode: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  has: 7f0000000000000000000000003cad2c29e3d480c123aa29277171f9ffffe682c8
  says: the immutable signer is 0x3cad2c29e3d480c123aa29277171f9ffffe682c8
  for:
  - what
- id: signercode
  code: '0x3cad2c29e3d480c123aa29277171f9ffffe682c8'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: vested
  call: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  fn: totalVested()(uint256)
  is: '0'
  says: nothing is deposited for vesting
  for:
  - what
- id: bal
  call: '0xe729b15de141944abcea3cceb8e4407ce0dafa08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5baa9832a16dff1b02e7d557649638e46934196b'
  is: '0'
  says: the contract holds no tokens
  for:
  - what
- id: claimed0
  call: '0x5baa9832a16dff1b02e7d557649638e46934196b'
  fn: totalClaimed()(uint256)
  is: '0'
  says: nothing ever claimed
  for:
  - what
- id: "who-sends"
  source: "0x5baa9832a16dff1b02e7d557649638e46934196b"
  file: "contracts/Claim/Claim.sol"
  line: 216
  has: "if (walletAllocation.wallet != msg.sender) {"
  says: "claim acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-5baa9832, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; should say: before the signer key moves to code, redeploy with a new signer and
    have the owner withdraw any deposit from this one; the card should also say the vesting period ended in October
    2024 and nothing was ever claimed (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Claim (verified MOJO vesting): a claim pays only with an allocation signed by an immutable signer
    (0x3cad2c29, plain, never sent; lines 197, 213-215), no setter, no ERC-1271. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17. The refuter''s objections are corrected: the card now has an action (redeploy with another signer first)
    and says nothing was ever deposited or claimed (totalVested and totalClaimed 0); the vesting end date it mentioned
    has no check, so it stays out. Stays a candidate (who holds the key).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (Claim.sol:213) reverts unless ECDSA.recover equals __signer, an immutable set only in the constructor (lines 66, 80); no setter and no ERC-1271 path"
  claims: "3bb052c38c93e6008bc80ae3b1506d736348472b8fe7033ce1e576c19628c043"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: beneficiaries hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "90d7d221cd4972b063ff44130af4fb3d6173ee6823cdd852cf4d5547725694e9"
related: []
---

## What happens

This vesting contract pays a wallet its tokens only with an allocation signed by one key fixed at deployment. If that key's account takes real code, every claim reverts. Beneficiaries cannot make it vouch. Today nothing has been deposited or ever claimed, and it holds no tokens.

## Evidence

- [claim](https://etherscan.io/address/0x5baa9832a16dff1b02e7d557649638e46934196b#code) reverts unless the recovered signer equals an immutable address set in the constructor.

## Reviewer notes

### Mechanism

claim (Claim.sol 206-233) recovers an EIP-712 WalletAllocation signature with OpenZeppelin ECDSA.recover (line 197) and reverts with InvalidSignature unless it equals __signer, an immutable set in the constructor (lines 66, 80). The immutable in the runtime code is 0x3cad2c29e3d480c123aa29277171f9ffffe682c8, an account with no code and nonce 0 at the block. No function writes the signer; the owner's functions are deposit, withdraw, timestamps, pause and setToken. The contract is not paused, totalVested and totalClaimed are 0 and it holds no MOJO, so no claim has ever paid; the owner (an EOA) can still deposit and open it. Amended text: beneficiaries send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: claim compares ECDSA.recover's result only (line 213).
- Ruled out: a direct path: the beneficiary cannot claim without the signer's signature; only the owner withdraws (line 107).
- Ruled out: fixed gas: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: path closed for good: not paused and the owner, an EOA with nonce 10, can deposit.

### Questions

- Who holds the signer key 0x3cad2c29e3d480c123aa29277171f9ffffe682c8 (the team or a service)? It has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

---
id: mintburntoken-bc786f34-signed-shortcut-lost
format: 2
title: 'WCALLO: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; the direct
  approve stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  name: MintBurnToken
  code: verified
  code_url: https://etherscan.io/address/0xbc786f34de2947fea02136090e3aa944b67c66ed#code
  copies: 6
  family: cbdfa96286020cf19e7b27b04bb5d468
  upgradeable: 'no'
  admin: '0x791f13557631edc03f4ffc587b9f3e0339d555ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, if the token is started, to use a direct approve instead of permit once their accounts take
  real code.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the EIP-2612 permit
  for:
  - what
- id: approve-fn
  selector: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: approve(address,uint256)
  says: the runtime code has the direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no final ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-2
  - what
- id: recover
  source: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: allow-write
  source: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the recovered owner's allowance
  for:
  - evidence-1
- id: approve-body
  source: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  file: lib/solmate/src/tokens/ERC20.sol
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
- id: supply
  call: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address at the block
  for:
  - action
  - evidence-3
  - what
- id: symbol
  call: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: symbol()(string)
  is: WCALLO
  says: the token's symbol is WCALLO
  for:
  - what
- id: owner
  call: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  fn: owner()(address)
  is: '0x791f13557631edc03f4ffc587b9f3e0339d555ba'
  says: the owner is 0x791f13557631edc03f4ffc587b9f3e0339d555ba
  for:
  - what
- id: owner-eoa
  code: '0x791f13557631edc03f4ffc587b9f3e0339d555ba'
  is: empty
  says: the owner is an account, not a contract
  for:
  - what
- id: owner-nonce
  nonce: '0x791f13557631edc03f4ffc587b9f3e0339d555ba'
  min: 1
  says: the owner has sent transactions, so it can call the owner functions
  for:
  - what
- id: set-minter
  source: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  file: src/lib/MintBurnToken.sol
  line: 20
  has: function setMinterBurner(address target, bool authorized) public onlyOwner {
  says: the owner authorises minters
  for:
  - what
- id: mint
  source: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  file: src/lib/MintBurnToken.sol
  line: 24
  has: function mint(address to, uint256 amount) public onlyMinterBurner {
  says: an authorised minter mints the first supply
  for:
  - what
- id: no-proxy
  storage: '0xbc786f34de2947fea02136090e3aa944b67c66ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address runs its own code'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MintBurnToken (WCALLO) is a verified solmate ERC20Permit token whose permit recovers the signer with
    ECDSA and compares it with the owner named in the call, with neither ERC-1271 selector in the code, while approve
    sets the caller''s allowance directly. A holder whose account takes real code loses the signed approval and
    an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL under PQ-19. The token has no supply at the
    block and its owner is a live EOA that can set a minter-burner and mint, so the card is filed as a finding and
    says so; six addresses run its code and the card is about this address alone. The refuter agreed and confirmed
    the live owner and the permit path with its own probes; the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate ERC20.sol 130-156 and MintBurnToken.sol 20-24: permit is the only signed allowance path, approve is direct, totalSupply is 0, and the owner (nonce 103) can set a minter and mint."
  claims: "c6285d3aa2665b899c0214807fba8b2963959ef3e24dd3cb73283c5d4e1cd4b2"
related: []
---

## What happens

The WCALLO token lets a holder set an allowance with an ECDSA permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist at the block; its owner can still authorise a minter and mint.

## Evidence

- [permit](https://etherscan.io/address/0xbc786f34de2947fea02136090e3aa944b67c66ed#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xbc786f34de2947fea02136090e3aa944b67c66ed#code) sets the caller's own allowance with no signature, and the code has no ERC-1271 check.
- [totalSupply](https://etherscan.io/address/0xbc786f34de2947fea02136090e3aa944b67c66ed#code) is zero at the block: no tokens exist yet.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, lines 116-160) hashes the Permit typehash, owner, spender, value, nonces[owner]++ and the deadline, recovers the signer with ecrecover (line 130) and requires recoveredAddress != address(0) && recoveredAddress == owner (line 154) before writing allowance[recoveredAddress][spender] = value (line 156). approve (lines 68-69) sets allowance[msg.sender][spender] = amount with no signature. Neither isValidSignature selector is in the runtime code, so nothing asks a holder's account. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts INVALID_SIGNER for that holder, while a 7702 delegation still recovers. MintBurnToken (src/lib/MintBurnToken.sol) adds setMinterBurner (line 20, onlyOwner) and mint (line 24, onlyMinterBurner): totalSupply is 0 at the block and the owner is an account with no code and a nonce, so the owner can authorise a minter and start the token. The contract is not a proxy: the EIP-1967 implementation slot is empty.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the runtime code (both selector checks are absent), and permit asks no account.
- Ruled out: another signed function left out of this card: the verified source has one ecrecover, in permit (line 130); no other function recovers a signature.
- Ruled out: a fixed gas amount for the recovery: the source passes no gas to ecrecover and the study's scan found no constant (scan.codes.ec_gas_const is null), so this is not a fixed-gas finding.
- Ruled out: a proxy or upgrade at this address: the EIP-1967 implementation slot is empty, so the code described here is the code that runs.
- Ruled out: a dead or unable owner: the owner is an account with no code and 103 transactions at the block, so it can call setMinterBurner and start the token; the token is dormant, not closed.
- Ruled out: five other addresses run the same code (the study's scan); this card is about this address alone and does not describe their state.
- Ruled out: a replay: the dossier holds no replay of this address's transactions (scan.families.*.replays is empty), so no real transaction of this contract is cited and the finding rests on source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

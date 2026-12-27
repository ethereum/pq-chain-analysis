---
id: warstaking-259c2ff4-fixed-signer
format: 2
title: Stakers' Rota tokens lock if the fixed exit signer's account takes real code
status: confirmed
severity: CRITICAL
justification: Stakers send the fixed signer's signature to exit; only its own account can vouch, and nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  name: WarStaking
  code: verified
  code_url: https://etherscan.io/address/0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the signer account free of real code until every staked token has left; no function can replace that
  signer.
evidence_level: source
checks:
- id: verify
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  lines:
  - 962
  - 963
  has: require(_verifySignature(SIGNER, hash, signature), "Invalid signature");
  says: leaveWar requires a signature by SIGNER over the caller, tokens, random numbers and battle indices
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  line: 1004
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the signature is checked only by ECDSA recovery compared with the signer, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  line: 921
  has: address public SIGNER = 0x2f2A13462f6d4aF64954ee84641D265932849b64;
  says: SIGNER is set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  lines:
  - 1039
  - 1065
  has: function setWarBondsContract(address _addr) public onlyOwner
  says: the owner functions set the war time, borders, burn rates, the Rota and bond contracts and the maximum type;
    none sets SIGNER
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: exit
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  lines:
  - 970
  - 1001
  has: Rota(ROTA_CONTRACT).transferFrom(address(this), msg.sender, tokenId);
  says: _leaveWar requires the recorded staker as caller and returns or burns the token; it is the only code that
    moves a token out
  for:
  - evidence-1
  - what
  - whose
  - justification
- id: caller-hash
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  line: 962
  has: bytes32 hash = keccak256(abi.encodePacked(msg.sender, tokenIds, randomNumbers, battleIndices));
  says: the signed hash names the caller, so each staker sends the signer's signature in their own transaction
  for:
  - what
  - justification
- id: signer
  call: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  fn: SIGNER()(address)
  is: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  says: the signer at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  min: 1
  says: the signer account has sent a transaction
  for:
  - evidence-2
- id: held
  call: '0xdfb29501b42f63a947ddc5249f185d6bcbe6986f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  is: 83
  says: the contract holds 83 Rota tokens
  for:
  - evidence-2
  - what
- id: owns5
  call: '0xdfb29501b42f63a947ddc5249f185d6bcbe6986f'
  fn: ownerOf(uint256)(address)
  args:
  - 5
  is: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  says: Rota token 5 is held by this contract
  for:
  - evidence-2
  - what
  - whose
- id: staked5
  call: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  fn: tokenToData(uint256)(uint40,uint40,uint8,address)
  args:
  - 5
  is:
  - 1687074011
  - 0
  - 0
  - '0x98cadac32d5026312b8c14269b0c0ff3c167298d'
  says: token 5 is recorded as staked by 0x98ca…298d, a user, with no battle completed
  for:
  - evidence-2
  - what
  - whose
- id: bonds0
  call: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  fn: WARBONDS_CONTRACT()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the bond contract is the zero address
  for:
  - evidence-3
- id: bondsrc
  source: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  file: WarStaking.sol
  line: 952
  has: WarBonds(WARBONDS_CONTRACT).burnForAddress(warBondId, msg.sender);
  says: staking burns a bond on the bond contract
  for:
  - evidence-3
- id: enter-fails
  call: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  fn: goToWar(uint256[],uint256[])
  args:
  - - 5
  - - 1
  from: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  reverts: true
  says: staking token 5 by its holder reverts at the block
  for:
  - evidence-3
- id: rota-ok
  call: '0xdfb29501b42f63a947ddc5249f185d6bcbe6986f'
  data: '0x42842e0e000000000000000000000000259c2ff4e10e7e2b31a2045c93ed8513299c8e04000000000000000000000000259c2ff4e10e7e2b31a2045c93ed8513299c8e040000000000000000000000000000000000000000000000000000000000000005'
  from: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  is: 0x
  says: the Rota transfer that goToWar makes first succeeds on its own, so the revert comes from the bond step
  for:
  - evidence-3
- id: owner
  call: '0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04'
  fn: owner()(address)
  is: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
  says: the owner who can set the bond contract
  for:
  - evidence-3
- id: owner-code
  code: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
  min: 2479
  says: the owner is an active account
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-259c2ff4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WarStaking holds 83 Rota tokens and releases a staked token only through leaveWar, which needs
    an ECDSA signature from SIGNER, set at deployment with no function to change it and no ERC-1271 path; direct
    pulls from the token revert. PQ-17 migration notice, INFORMATIONAL: if the signer''s account takes real code
    every exit fails and the tokens stay locked (impact funds-locked); an EIP-7702 delegation keeps working. At
    block 26,438,999 the signer has no code and has sent a transaction; new staking is off (the bond contract is
    unset) but the live owner can set one. The refuter agreed with every part. Whether the Rota token has its own
    admin path to move tokens held here was not read (ruled_out says so).'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: leaveWar (WarStaking.sol:962-963) needs ECDSA.recover == SIGNER, fixed at line 921 with no setter or ERC-1271; _leaveWar is the only exit; node confirms 83 held, token 5 staked"
  claims: "de5b8d5a5344700aef180faf3929fbf53ce9e4778583f5457abc0a2abfb2b98d"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: leaveWar (WarStaking.sol:958-1004) needs ECDSA.recover to equal SIGNER (921), which no owner setter (1039-1065) writes; 83 Rota held, token 5 staked: stakers lose"
  claims: "2ba888fb9fe00fccd7cec77120e9625fa249bee2331b290444c3a7f9fbf59af9"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "3e0c1291ede4d2404d900ac744cccf9b54fd327c6382e4a8215febd97644b079"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and header facts re-ran ok, no other card covers this issue; no owner function writes SIGNER or moves tokens out: CRITICAL by R3/R4."
  claims: "3e0c1291ede4d2404d900ac744cccf9b54fd327c6382e4a8215febd97644b079"
related: []
---

## What happens

Stakers get a Rota token back only by sending, in their own transaction, a signature from a signer set at deployment that no function changes; 83 are held. If its account takes real code, exits fail: a warm signer does not help, and only that key's own account can vouch, not the staker's.

## Evidence

- [leaveWar](https://etherscan.io/address/0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04#code) frees a staked token only with an ECDSA signature from SIGNER, set at deployment with no setter.
- The [signer](https://etherscan.io/address/0x2f2a13462f6d4af64954ee84641d265932849b64) has no code and has sent a transaction; the contract holds 83 Rota tokens, token 5 among them, recorded with the account that staked it.
- New staking fails: [goToWar](https://etherscan.io/address/0x259c2ff4e10e7e2b31a2045c93ed8513299c8e04#code) burns a bond on a contract the owner set to the zero address; the owner can set another.

## Reviewer notes

### Mechanism

leaveWar hashes the caller, the token ids, the random numbers and the battle indices, and requires that ECDSA.recover of the eth-signed hash equals SIGNER. ECDSA.recover calls the precompile with all gas and has no ERC-1271 branch. Then _leaveWar, for each token, requires the caller to be the recorded staker, the war time to have passed and the battle index to match, and either burns the token or transfers it back to the staker. SIGNER is a storage variable initialised in its declaration; no function writes it (the owner functions set the war time, borders, burn rates, the Rota and bond contracts and the maximum type). No other function moves a token out: there is no withdraw, rescue or approval path. The contract is not a proxy. At the block, SIGNER is an account with no code that has sent one transaction, the owner is an account with no code that has sent 2,479, the bond contract is the zero address so goToWar reverts after the Rota transfer succeeds, and the contract holds 83 Rota tokens; token 5 is recorded as staked by 0x98cadac32d5026312b8c14269b0c0ff3c167298d with no battle completed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature only compares the ECDSA recovery with SIGNER (line 1004).
- Ruled out: a way to replace SIGNER: no function writes it (owner functions at lines 1039-1065) and the contract is not a proxy.
- Ruled out: an exit without the signature: tokens leave only through _leaveWar, reached only from leaveWar after the signature check (lines 958-1001); no owner rescue exists.
- Ruled out: a rated signature finding: the signature is checked in the same call that uses it, and nobody acts on it beforehand.
- Ruled out: a gas budget fixed in code: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: not checked: whether the Rota token contract itself has an admin path that could move tokens held here; the card speaks only of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: stakers send the fixed signer's signature, and only that key's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.

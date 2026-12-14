---
id: launchpass-5f4336f5-rotate-signer-before-migrating
format: 2
title: Launch Pass allowlist mints stop if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f4336f57cf41821522f1777321462b108de55c2'
  name: LaunchPass
  code: verified
  code_url: https://etherscan.io/address/0x5f4336f57cf41821522f1777321462b108de55c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0da14f46595850627bcdb19060bdfb0f4cc5e8f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the allowlist key with setAllowlistSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: mint
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/NFTPass/NFTPass.sol
  line: 134
  has: function allowlistMint(bytes calldata signature) public whenNotPaused requiresAllowlist(signature) payable
  says: allowlistMint is open to any caller with a signature, while the contract is not paused
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/SignedAllowlist.sol
  line: 69
  has: address recoveredAddress = digest.recover(signature);
  says: the signature over Minter(caller) is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/SignedAllowlist.sol
  line: 71
  has: require(recoveredAddress == AllowlistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with all gas and has no ERC-1271 branch
  for:
  - notes
- id: rotate
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/SignedAllowlist.sol
  lines:
  - 48
  - 51
  has: function setAllowlistSigningAddress(address newSigningKey) public onlyOwner { AllowlistSigningKey = newSigningKey;
    }
  says: the owner replaces the signing key in one call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guards
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/SignedAllowlist.sol
  line: 54
  has: require(AllowlistSigningKey != address(0), "Allowlist not enabled");
  says: the allowlist mint is closed while the key is unset
  for:
  - evidence-3
- id: caps
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/NFTPass/NFTPass.sol
  lines:
  - 102
  - 108
  has: require(balanceOf(to) <= (_maxPerWallet - 1), "Exceeds amount of passes per person");
  says: each mint checks the per-wallet limit and, when maxSupply is set, the token counter against it
  for:
  - evidence-3
- id: withdraw
  source: '0x5f4336f57cf41821522f1777321462b108de55c2'
  file: contracts/NFTPass/NFTPass.sol
  lines:
  - 147
  - 150
  has: Address.sendValue(payable(owner()), balance);
  says: the ETH the contract holds is mint proceeds the owner withdraws
  for:
  - whose
- id: owner
  call: '0x5f4336f57cf41821522f1777321462b108de55c2'
  fn: owner()(address)
  is: '0xd0da14f46595850627bcdb19060bdfb0f4cc5e8f'
  says: the owner that can replace the signing key
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: layout
  storage: '0x5f4336f57cf41821522f1777321462b108de55c2'
  slot: '0xd'
  is: '0x4411f51e130e8cec5e40f5c8c6b2f98018a096302e9ad3cf6220c2cc8a8b53e4'
  says: slot 13 holds the DOMAIN_SEPARATOR computed for this contract, so slot 12 is AllowlistSigningKey and slot
    14 the token counter
  for:
  - evidence-3
- id: signer
  storage: '0x5f4336f57cf41821522f1777321462b108de55c2'
  slot: '0xc'
  is: '0x000000000000000000000000d0da14f46595850627bcdb19060bdfb0f4cc5e8f'
  says: the stored allowlist signing key is set and is the owner's address
  for:
  - evidence-3
  - what
- id: signercode
  code: '0xd0da14f46595850627bcdb19060bdfb0f4cc5e8f'
  is: empty
  says: the signing key's account has no code, so it can sign today
  for:
  - evidence-3
- id: paused
  call: '0x5f4336f57cf41821522f1777321462b108de55c2'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - evidence-3
  - what
- id: maxsupply
  call: '0x5f4336f57cf41821522f1777321462b108de55c2'
  fn: maxSupply()(uint256)
  is: 0
  says: maxSupply is zero, so the supply cap check is skipped
  for:
  - evidence-3
- id: perwallet
  call: '0x5f4336f57cf41821522f1777321462b108de55c2'
  fn: maxPerWallet()(uint256)
  is: 1
  says: each wallet may mint while it holds no pass
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f4336f5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Launch Pass: allowlist mints count only on an ECDSA signature from one stored key, which the
    owner replaces with setAllowlistSigningAddress; the key is the owner''s own account with no code, and the path
    is live at the block (not paused, no supply cap, one per wallet). Re-rated from LOW to INFORMATIONAL (PQ-17),
    a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint compares ECDSA with the stored key (mint, recover, compare); owner-only rotation (rotate); key is the owner without code; not paused (paused, perwallet)"
  claims: "a5bf831e15626262770f78907e7999c20cefa14fa63df13f16eff52ae7ab0032"
related: []
---

## What happens

Launch Pass lets an allowlisted wallet mint a pass with an ECDSA signature from one stored signing key, today the owner's own account. Minting is open. If that account moves to real code, allowlist mints stop until the owner sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- [allowlistMint](https://etherscan.io/address/0x5f4336f57cf41821522f1777321462b108de55c2#code) recovers the signature with ECDSA and requires the stored signing key.
- The [owner](https://etherscan.io/address/0xd0da14f46595850627bcdb19060bdfb0f4cc5e8f) can replace the key at any time with setAllowlistSigningAddress.
- The [owner](https://etherscan.io/address/0xd0da14f46595850627bcdb19060bdfb0f4cc5e8f) holds the signing key and has no real code; mints are not paused, uncapped, one per wallet.

## Reviewer notes

### Mechanism

allowlistMint (NFTPass, line 134) is public, payable, whenNotPaused and runs the requiresAllowlist modifier (SignedAllowlist, lines 53-73). The modifier requires the stored AllowlistSigningKey to be non-zero (line 54), builds the EIP-712 digest of Minter(caller) under this contract's domain, recovers it with OpenZeppelin 4.8 ECDSA.recover (line 69; ecrecover at ECDSA line 152) and requires the result to equal AllowlistSigningKey (line 71). There is no ERC-1271 path. The mint then checks the price if one is set (lines 116-119), that the caller holds fewer than maxPerWallet passes (line 102), and that the token counter is below maxSupply when maxSupply is not zero (lines 106-108), and safe-mints to the caller. setAllowlistSigningAddress (lines 48-51) is onlyOwner and replaces the key in one call; the owner is an account, so the owner can still call it after moving its own account to code. Storage: ERC721 slots 0-5, ERC721Enumerable 6-9, ReentrancyGuard 10, Pausable and Ownable packed in 11, AllowlistSigningKey 12, DOMAIN_SEPARATOR 13 (checked against its computed value), the token counter 14. At the block the path is live: the key in slot 12 is the owner, an account without code; paused is false; maxSupply is 0, so no cap applies; maxPerWallet is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: the modifier calls only ECDSA.recover and compares addresses (SignedAllowlist, lines 69-71).
- Ruled out: a direct call that does the same act: the owner can mint to any address with safeMint (line 125) or open the public mint (line 78), but neither lets an allowlisted wallet mint itself under the allowlist; this is a different act, so the signed path is not a shortcut beside a direct call.
- Ruled out: a gas amount fixed in code: ECDSA.recover calls ecrecover with all gas (line 152).
- Ruled out: a signature another party already holds and acted on: the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

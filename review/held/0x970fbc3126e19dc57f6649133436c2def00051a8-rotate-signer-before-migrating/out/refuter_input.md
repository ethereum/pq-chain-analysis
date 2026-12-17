# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
EterArt signed mint fails once the issuer's account takes real code

Contract: EterArt 0x970fbc3126e19dc57f6649133436c2def00051a8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code)

Why this severity: Works until the issuer's account takes real code; the issuer can replace the key with changeIssuer first.

What happens: The signed mint requires ecrecover of its signature to equal the stored issuer. The issuer can also mint directly with mint(uint _tokenId, address _to). The issuer has no code; if its account takes real code without calling changeIssuer, the signed mint stops accepting signatures.

What the team can do: Call changeIssuer with a new key before the issuer account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) recovers the mint signature with ecrecover and compares it with _issuer.
- [changeIssuer](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) sets _issuer when the issuer calls; the issuer has no code and has sent 44 transactions.
- [mint(uint _tokenId, address _to)](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) is a second way to mint, open only to the issuer.

# Sentences of What happens

- what-1: The signed mint requires ecrecover of its signature to equal the stored issuer.  (checks: sign-decl, recover, compare, issuer-decl)
- what-2: The issuer can also mint directly with mint(uint _tokenId, address _to).  (checks: direct-decl, direct-guard)
- what-3: The issuer has no code; if its account takes real code without calling changeIssuer, the signed mint stops accepting signatures.  (checks: issuer, issuer-code, recover, compare, rotate-decl, rotate-guard, rotate-set)

# Other parts and their checks

- evidence-1: checks recover, compare, issuer-decl
- evidence-2: checks rotate-decl, rotate-guard, rotate-set, issuer, issuer-code, issuer-nonce
- evidence-3: checks direct-decl, direct-guard
- justification: checks compare, rotate-decl, rotate-guard, rotate-set, issuer, issuer-code, issuer-nonce
- action: checks rotate-decl, rotate-guard, rotate-set, issuer, issuer-code, issuer-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] sign-decl: the signed mint takes a signature and a price
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 315, "has": "function mint("}
    found: EterArt.sol lines 315-315: function mint(
- [ok] recover: the signed mint recovers the signature with ecrecover
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 328, "has": "require(ecrecover(keccak256("}
    found: EterArt.sol lines 328-328: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n", length, m_token, m_price), v, r, s) == _issuer);
- [ok] compare: the recovered address must equal the stored issuer
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 328, "has": "v, r, s) == _issuer);"}
    found: EterArt.sol lines 328-328: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n", length, m_token, m_price), v, r, s) == _issuer);
- [ok] issuer-decl: the issuer is stored in contract state
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 65, "has": "address public _issuer;"}
    found: EterArt.sol lines 65-65: address public _issuer;
- [ok] rotate-decl: changeIssuer changes the stored issuer
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 212, "has": "function changeIssuer(address _to) public"}
    found: EterArt.sol lines 212-212: function changeIssuer(address _to) public {
- [ok] rotate-guard: only the current issuer can call changeIssuer
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 213, "has": "require(msg.sender == _issuer);"}
    found: EterArt.sol lines 213-213: require(msg.sender == _issuer);
- [ok] rotate-set: changeIssuer writes the new issuer address
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 214, "has": "_issuer = _to;"}
    found: EterArt.sol lines 214-214: _issuer = _to;
- [ok] direct-decl: a second mint takes a token id and recipient with no signature
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 306, "has": "function mint(uint _tokenId, address _to) public"}
    found: EterArt.sol lines 306-306: function mint(uint _tokenId, address _to) public {
- [ok] direct-guard: the direct mint requires the caller to be the issuer
    {"source": "0x970fbc3126e19dc57f6649133436c2def00051a8", "file": "EterArt.sol", "line": 307, "has": "require(msg.sender == _issuer);"}
    found: EterArt.sol lines 307-307: require(msg.sender == _issuer);
- [ok] issuer: the stored issuer at the block
    {"call": "0x970fbc3126e19dc57f6649133436c2def00051a8", "fn": "issuer()(address)", "is": "0x19c6cda3d71bb9fdae267753e048dec7e4195756"}
    found: 0x19c6cda3d71bb9fdae267753e048dec7e4195756
- [ok] issuer-code: the issuer account holds no code at the block
    {"code": "0x19c6cda3d71bb9fdae267753e048dec7e4195756", "is": "empty"}
    found: empty, 0 bytes
- [ok] issuer-nonce: the issuer account has sent 44 transactions
    {"nonce": "0x19c6cda3d71bb9fdae267753e048dec7e4195756", "is": 44}
    found: 44
- [ok] total-supply: 97 tokens exist, so the contract is in use
    {"call": "0x970fbc3126e19dc57f6649133436c2def00051a8", "fn": "totalSupply()(uint256)", "is": 97}
    found: 97
- [ok] code-here: this address runs the contract code itself, not a proxy
    {"code": "0x970fbc3126e19dc57f6649133436c2def00051a8", "is": "contract", "bytes": 5101}
    found: contract, 5,101 bytes
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x970fbc3126e19dc57f6649133436c2def00051a8", "has": "1626ba7e", "absent": true}
    found: absent in 5,101 bytes
- [ok] no-1271-legacy: the runtime code has no legacy isValidSignature selector
    {"bytecode": "0x970fbc3126e19dc57f6649133436c2def00051a8", "has": "20c13b0b", "absent": true}
    found: absent in 5,101 bytes

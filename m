Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198416;
	b=e/+5Wz8OtIgaidl6TGhM1jb9s4igVtvhCrKKwDTVeBwXjyFvN2JwItFsy5yPZIAoYtwI
	 D1rnlptNp3cKQlyyN7ArKpYVaMzX9bL3QOFYCVZncjEWrCbdb6os+rV+6bh0y5flCx+a5
	 reyJpAi/aYufw2c8BkUbVb/73nPKidHQB6Ah4h7A9BbKqN+2t26QF9ua/uNU4ZSvBf4yn
	 Jq+1K70sj/IRvCzaeE2tX/hdsxSnLecaDyNnI9aiBsPtzXVOl8w0CKybutjI/wfUMjdli
	 8/J6F8j3EchSxsAnPQDWfMSLk3yhouQfCV+m5E97fh1ER3vr2RO35JtOytkWByfHRig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MOsj/BHLtQeTk8yh0SJjGxbnAbrU1zqKvt1055ZX7+4=;
	b=E/DQVO4Fuv6Uj6Btdlol1UiR/PrDA8QUZJB0Av4yHum77JpRLgStnnV4GsmRN4YWdPfc
	 CdyQ7GMQ2LrWwI3amqAN05LDMx0K0iC+eycqlyKKiVVY+nVu2NjfqsakYB9lZM1lnahaZ
	 bQihujR2xLOQyMdTxR9BLshkUcooITgbAVU5Cje25b2HvgP/4qjezdrkXm0yhNOsoOTX9
	 c/vSfOhyJIYkSskmmAcl/btGkxXt1M1VNHcR+QdiF8/b+eFvlxVn7GmQ/hV+4LtFzgJU3
	 /JKN7RGCMXMcj2dEmKdLVDUkrlHn6D6U4vPrEtAvCOCrTNAqw1R3W26K4gZMYiHctcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KTnq7TOi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92344606A32D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 21:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92344606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KTnq7TOi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso1787696f8f.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 13:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797198415; x=1797803215; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOsj/BHLtQeTk8yh0SJjGxbnAbrU1zqKvt1055ZX7+4=;
        b=KTnq7TOiLYVcwsvujTCUEV3qarDErDPThz1TuXpw1GKDPnCkwYxoMbs5CnFLV1gBDO
         ycfK8iHOeN+K/75iLDxpHb/VMQ0ot9+VSKu/cWHbRIYzpcYmJ92c7BDCoSy4XPbq11iz
         A0opK49mOCkOc9vQ5fgnzgzp8v17+WA2Jbr/9i7VuB2IL9LaIiy92JCRccZBD316FQO8
         tirEM00hgfssxbABGQt4YDsCa6dXYXL8xXtNtIda4Sp4/Ic+iN1z+9rVUqqmlRDQgDwx
         5LKA0h5ZV0+Sw5Mil8KHMDY14cijz24/nkGm9zuF5YfCw9NP08/zQekiYWxJ+petYT10
         i96A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198415; x=1797803215;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MOsj/BHLtQeTk8yh0SJjGxbnAbrU1zqKvt1055ZX7+4=;
        b=fbrhcbQzMnWlMNAueO+mQZOkNu2LAs/cBjNXkr7A9aAimu9/4Gbcp4pi8WNyeRXIRR
         6yPI0sPRA4nacawzISei93N+NRQv+F4oGfOmlBrzCLBGsnqdE/M/9Fwh1LlHf2FgBTES
         GpWImvsa3le75JZ69AXRAnbRYHfEvNKoaqVZz9AjEdPCrvIgbG71rF3rsc00azPWB7TD
         VsFkchEvolbU4IpwIYrejP2NcJnLqV7bXB4+TZraK6rPAYeEIT+ZSTfGk2TodKGU69ur
         7pV5EGk/vo3L1aGZjP0Ea/57h+iurlacwUU5KxZRquxoT3ZI/yXxU5uXJm7ujrxM0ynh
         nbPg==
X-Gm-Message-State: AB4q+uHYquU4pZ1TEvPgfMLYjpfZxeaOwb0FIYym5qCuWqvxRDVyMBMl
	H5BcFG1+IZeUmobWqTcA9ec4hemxjfFyM0cPtfEt/7afztdEcOoOJy3x0RvSRnIiV5I1c60jSLJ
	O8uH7Djk=
X-Gm-Gg: AZFdTZfmI4q1nHTlKn0n4j1yyh2Sv08LV9hNnf0LtGTLs9hQUVvNxg8HKW7BBGIndK9
	a+U+ek8NFPceOsLBln60saWccMvKxQb64VyX8dnPUf7wthAhZJCBH9Za69A5xvklTHANrk45pji
	s4a7Qq3y9rBMrpqxW6V/pbXnkO4V/w8iFT1kl8vYYMwOopSciOCB4HQ4LjK3CwF9S95fwX2txuy
	J/G+D2BrboyBr1OAHAdxFEdtnhEOUXQ6YlGOa19Cg0MN5C5k9AdChu8OXOmzmegiSBQjFrapHCG
	uYOWZloBQtmiYka2cMkJyv6xpbdyFrBFLxdgUr6+Ex7DM3fkH8DU8RJUlX779a3D3ouqClHrNtH
	X8IDpDRW96aSMg5SJXqmXBla1PnGU+I5lWLEmzOfx1ty3pPJGaAHSjituU2qDSBSC9XGtVVk8Tx
	3Z6w+5jDed0/rX1Lk2E8SvyM+fkkD5O5W4H/fLlUR/yb/HQqc/ufdVaENqtExMoF3+c+oqvfB5Y
	XiELpusHRWQCNNpx9wd6kiMZabHaOYDjV7KAJggizxx4X+y/WYujmKjR9yagnklu2GtAT6I53Kt
	HTlC8Xi7MqaCOvcT48jLX5rUTaaTnTDH6txDC3Ydj6g1DVfkFASYx4UkkEzfiXGYfHddDX9fyf7
	EFblZ
X-Received: by 2002:a05:6000:1885:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e4e5b465bbmr9675014f8f.26.1797198415042;
        Sun, 13 Dec 2026 13:46:55 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm6454135f8f.54.2026.12.13.13.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:46:54 -0800 (PST)
Message-ID: <022c9308-4859-48f1-9480-82f5061dba09@blackwall.org>
Date: Sun, 13 Dec 2026 23:46:54 +0200
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 11/12] selftests/bpf: test XDP multi
 attachments
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261213211334.3483437-1-razor@blackwall.org>
 <20261213211334.3483437-12-razor@blackwall.org>
 <sashiko-outbox-267286@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-267286@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 23:27, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: xdp_redirect() redirects sync_rx() marker in
>    test_redirect()
> --
> 

I think this is fine as is unless I'm missing something. The marker
follows the same redirect as the test frame so it should still order
behind it. The check is meant to catch the wrapper passing a
redirected frame and in that case the marker would be passed too and
reach xdpm1's tc ingress after the test frame so the check should
still fail. With the redirect working, I don't think anything is left
queued at xdpm1's ingress to drain.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064870;
	b=WM7uM1wSk2kowmxzalMDpP1Etf9NVZX4u7w69bXGXltkyLIeUyyL4fnVS5GxSuXSL+g/
	 8pHzoheirMhb/72xz68uSvsBkN9xLLR6SLhJhPoWV7SSU9Qpn3/TIwXjKqrJ1Z+7YXsje
	 usvFduTb3kfngHF83E3ytWRaiMf33d+Loxl2eY7bqBTC5VBIimfmk96+xb6j4a4zmEfbd
	 56QRs9d0wbrGd9NRf6jA5bo/xjaD9N3fyV3YO9Gc0CMGOGT6Lb6TW3AtbkSfCQKXYCzd/
	 xPxeV7BYHhVRKnOJlZici2NGZm+Fw5vA4Dng5xkro9dEoAoSROJMSKGWJb0bT4tEi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+rd3RU2NI/RmpWgLqTMhD7010BvPBfdJkpznQDHU2QA=;
	b=g/YNANR4Me/5a/Q8Eww7dXnObI/OCwaqIWgWG6koa4ahRaT3jlnqxCkW9UI/ICHSrrMf
	 rCjS/ZxydWn0rZXB8LgMX4qxve88+AD1h2GLPCJgjSRZvYHdb566cLunjx7N1Ty8RqxfD
	 B6c0al1PvwJ1/tij6oYMUjJvLM4X69AVh3ift4M/YTsPCmYKrvSiBItalc0Ot6EiNS38G
	 RBoKO12sk14fgVbsk5aATA0cewPf8XF95/7kxYgg1axAU/3bhD3Pcj57pjrHErDiRZRVC
	 s5Y0qEzU6lP/ER9D4cleQudLaHzd70yKGEGpl5ZbPV3BctFCUhPGR3sRnqzvGpU8D/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MX4CyEFQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A490F606A325
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 18:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A490F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MX4CyEFQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so88943665e9.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 10:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796064868; x=1796669668; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rd3RU2NI/RmpWgLqTMhD7010BvPBfdJkpznQDHU2QA=;
        b=MX4CyEFQai6Dhi1r62Zt46FjWTTs+raNRLK5xN6ARw9ZbRz+MiHrZO0hbQdnWXhb0H
         BoFaXzLMh4dhdelVUHr72Qssed8rtci8anWm0UbPtXMgeCyLMnA3yvsnUMKd0Fqj7G/+
         7oJcQPTSTIlTg3LxrtXxivJW9Vc9yVZjcJCChPYET7Fip4ntNeRyMCWX/ezMAP5N+Umg
         jw0tnqiVrr/JrcP9S7hBL+7hN9+QcrsBor6mVVohFiz1pfzkBFG/iMmL10U2yMORNGQQ
         FkMzDH/v1Ysb+2t+OCjIwwR1eIUWZA+5Zi1AWntdSYPWK58UbQRG1BMHbje+CXrbJt2z
         6x5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064868; x=1796669668;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rd3RU2NI/RmpWgLqTMhD7010BvPBfdJkpznQDHU2QA=;
        b=KZGlAGN4owYqbu1CJW/iMwWEKbpTbteO+mEDQxCJtIg3APs5GRfX+qxIYEsX4RTtV9
         WkY/xlRvfMPasZdyi4F2CtqyUzxIffuEEP7JmQ/ENMEe3aUGuClY+rwlurv8ilijCRqV
         Mj/w6AOswa7EO7wkYLOvGHHNL/TMRwr/5VjDuMPqeoZ2DoJK02f6/iE8lONEOYGvB/Fk
         JjsUvAuWP7RfBLNU9uzYccA4KF1a0U/sK/GLcdJb95Hq/3XMK2Ou/A6omfLU6BOU4nNC
         Yi0+QocEbKLPJzSrRy9wIhQ8awyrOnYPf1YGq510GhNl59y5mad83hTXiTOMlU7kUkDb
         ejmg==
X-Gm-Message-State: APuU4Z+F7Vme2fYvAFteZczAFENIf2ZM+BH5SIWvCQCQZtrG5THI8RBo
	Kzd1Rfj6qVZZD0c0ulOMHyh9t+DubYstckNv9AQCTsQBrVpbv8kOgHWxzxwGlYvhhaHai6QrUo+
	6JFUQFTNdZQ==
X-Gm-Gg: AZFdTZe6BU9o2z9cTcrM3whWznTDd4e3ktV9jV1Ti+m8Hdd9bzkRPZmupLDn+D3nZ/k
	HiCkIn4TfKsv4n6VrN6xVsxJAp0hC5Frt9hQaKmfj4SX8Q/yfXp6jcrBlBt2Z7Z55Ozrnda0FSe
	6j2zG3PdLAHiA9eva4jsHjQ4Z8EG9fgUlGTDOuUQaUqH+TwclQXEsKJB0owX7Y2texF7O8pFOP9
	cUv5CeGn23UhXx+EieVHxgV1Uyb9CqK4ddkWTcLjX/Hqs1tgPx1iTcE1Ml6FfTjiya5GxXUqGr8
	BS2Tfatb4oe/sxgHkdgdZru5CxnHhH3al5C0iyAczasCqr7WmSaN45K5Ts3A+hHUJJF7BcG/pMJ
	tbf+rvJJk/nmyZZ6LDiQZoBy01q6VyR4m9D8GTxBKIgTWcovFRxOSsfo3GbiBJ18UGAf7czI+CH
	qri4yPmSCsfKLtX5idgmpqV/i4bqx5lL/3iZYl+jdTR48BCZDPpPNBvsFe1RcjJEogCuigqjtuy
	FYrUToJd7psmSXYasDyH5Sd7vquJbEtLOs9bA764BIY73+mcXJYyhO0Jy8Ff1Y9pbWXcD0/NSmT
	8lZ3Am5ns1HPpaY4L/nCyLM+lv9DeP633akAgmYRm8KPFFlckgta5VWtaYI=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr716391355e9.31.1796064868133;
        Mon, 30 Nov 2026 10:54:28 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm238372415e9.13.2026.11.30.10.54.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:54:27 -0800 (PST)
Message-ID: <3ec7a0b7-a10e-44e2-b862-13bce06e0264@blackwall.org>
Date: Mon, 30 Nov 2026 20:54:27 +0200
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
Subject: Re: [PATCH bpf] bpf: orphan unsafe prefetched sockets in
 skb_do_redirect
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261130182424.2879469-1-razor@blackwall.org>
 <sashiko-outbox-241865@kernel.org>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-241865@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 20:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] netfilter: nf_queue: use-after-free of syncookie reqsk listener
>    in __nf_queue() [1]

this is a pre-existing different problem that will be fixed in a different way
(already discussed in a separate thread)

Cheers,
  Nik


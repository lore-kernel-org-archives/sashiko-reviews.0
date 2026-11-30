Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051560;
	b=avRE8bPROzspBVfGVf7+oDOizeUWIFf5mnH3QMrKQYDp8Y8P9NT6FEq7Cx8E0rhV+74G
	 yx6TD+TpwIO84kZI0xRzN26QF1I8W096PPbZNBym0KrE5booW2uM1QniQ/yeRIWItElMP
	 /GjBVKRovAzbi3w7tuz8PMYW1Qy35F+tcWaiQTlrhuZI4g/b1ERyrro4Ed/1xe4Iv53sI
	 TfYLW8dkQ0bZCeytMuzjQA11SSugA5kGnKcrqhjCYpn4qnk1oUH9rqXNGQoL6qvXezRIC
	 0rudnZPOJ0w9a0J7GkRUbfoAyxu0VH3H6852jjtZgcOxGOEOe5Dc7bVxAgSX8xyA2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051560;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+V8reW+OEuWcMqeaeRPxdfch6bBVF7C4P2UEcL+gUuA=;
	b=roEACHfigI4JRv4AxM+54w2fYi62kpxc/Txll/EgqcHyqmvxFZA7Qjb5Tic7yysaCpWy
	 TDHZigmItR9Uk5PuF67aDtamFLraFgPVVa943KoOledbhVJcGmHd4s6TCij8+DWA23Y7p
	 PlMOSPFQds/gJiPBjRK0gkRzGphLlqqjs6Q2DYCSFj520KnnRH9zeqLJuIZQWERdDIWtA
	 o5VeTXUOTafu5VZmFXzkZcYPJSBAnZbhM4G2bHyMmLzie30vgnvsd6TkW3spC+gewECn4
	 IzvYHE+xiIgmG99s0x7eiq8Ivt3kAPEZZuR+d3NLBW1fYv3sdgYtaXIjl2COprQNtUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LkrZmWor;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790CC606A325
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 15:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LkrZmWor
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QGDumdZUQrKXiqatCJni0owYAx7N1Y0Gh5y19E2vxTA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796051557; v=1; x=1796656357;
 b=LkrZmWorKhhMfaI5JG5nqpf7reeMlQ8EWb8wHajrfRgVFuOs0gOyjLRRjKgOopb7ffq5ZsWD
 bxiWaWD3jPmUrhKmVUAiNY6f4gOXpFzQZCcCS/5xoZtgl3wAqOwTM9JSnLesn2ETnfNVgiUZXGN
 n6TakOhCXhfPpy9CMr4XwB1I=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b9dadb7eaf33b6fb;
	Mon, 30 Nov 2026 15:12:37 +0000
X-Mizu-Trace-ID: b9dadb7eaf33b6fb
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6689e87.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 07:12:33 -0800 (PST)
X-Gm-Message-State: APuU4Z+ZKglOsUUI98Xzdn73nTWNgmNPi0ZVi1aU+1YXzvH1zwFi73LE
	ZXkN5mVN/BEI0B3mMHPiG7+7xDpdNpAXFlqnZhRu+ai8xWhwOPvUtPvTXadQEtmLSNREJr/ESsd
	YuJFowPDdlORBHXhdsu/eoLXe5wgpLKjUoYKMpi4L
X-Received: by 2002:a05:6512:3502:b0:5c1:488e:a067 with SMTP id
 2adb3069b0e04-5c200ba538amr913409e87.16.1796051552216; Mon, 30 Nov 2026
 07:12:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
 <20261130144438.3176276-3-fuad.tabba@linux.dev> <sashiko-outbox-241445@kernel.org>
In-Reply-To: <sashiko-outbox-241445@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 15:11:56 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxh1bvJn+GVcDOMCUwFdqG8KA3et8LnD78tTM9ACKc70w@mail.gmail.com>
X-Gm-Features: Aa3M54qQ88NKoF8fTSQSuyqVmFhGFOFtBLltDFBp7gmoHoVfguwOe-3ASo6V_vY
Message-ID: <CA+EHjTxh1bvJn+GVcDOMCUwFdqG8KA3et8LnD78tTM9ACKc70w@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: arm64: Reject KVM_RUN on a vCPU that's no longer initialized
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 14:55, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] KVM: arm64: stolen time underflow in kvm_update_stolen_time()
>   [1]

Known issue, Dongli Zhang's series fixes it [1].

Cheers,
/fuad

[1] https://lore.kernel.org/all/20260904175550.430266-1-dongli.zhang@oracle.com/

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787367;
	b=OCt9Z/4KjLtpm6Ml4X7t93vRqbjoCI6uIbf165sp8w09+noFQG7TWQGRh0jxoLm7fX8G
	 yYKKD+BupyZVCjAm7T2K8jmWoTBKWdfomnJo9QfPDx8K9jhPBHFHKT0gSirNj3Z4E2oRc
	 z0YkJVQkoJvDC6T19HN8CKIpX4IXDVqD6X/pPPUaHJHy4hCf177psBwBCkNIIDfnnTnnz
	 /T92bQPVgBvJsUgpI8s+h9WEMPIefKtQsFBzaHIXkAP+2kcjIyYm+qawvy24IfSRSQvLL
	 dVq2d2kbiPu8Qq5fPfsnzEM181pq+n3+miK9l30m2tgP5L86hyyU2VMbbxv4OR50elQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=me2vjdxEx/pynIfve2RqscsLwlaQ9bxpLntO68GzTLU=;
	b=S0kNBu3iniyOFeCFQ7HUsLjWbVXm09P0ZrPiKw+CmZWNGx4bpU0Q1K8BAjoWfwhslD74
	 dI4IeFSM864fEIrLFrX8Y/K4SoS2HhXRO2bIt9smeygVxcrm7DmS2I+f9GG5GlbLRLn9c
	 htwZHRI3uiGl4malqTmCaMswNzXTiGFpoKZiHshKg9BsbL7zSZEj6cYv8LG5eg1dNz+bU
	 McWjqizFmVyLAghZiv+Su+6gdySg2iDWY39DKgiLY3SP2OdLGhXvtPPzPP/P5Qq+lOLqS
	 Bjc6bWCh7OQwZ7OK819X5ilyubV79oQvBUiOHYvhhfNT5w58/wImfw80sLgfO7Qjn8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jY7K8iZL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B9D606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 17:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jY7K8iZL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so25856735e9.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 09:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787366; x=1798392166; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=me2vjdxEx/pynIfve2RqscsLwlaQ9bxpLntO68GzTLU=;
        b=jY7K8iZLlTaPbSojBy5r2lqfgZjN6TnPtaX19J2ajP/oIzSNmLcRFAgFh59gTsJC6a
         N/GCOOk3DufUhje3aa4oPJ7iMXGhPlLpTa36FvIHajJGOCdN41ECT6MphBQvMR6Z+Dk+
         UsoVDKruuGyxV0qK0YeRqlAhEKaLvABK5xE8A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787366; x=1798392166;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=me2vjdxEx/pynIfve2RqscsLwlaQ9bxpLntO68GzTLU=;
        b=Fmtq5cftMQPRXK5PUa0EMDt5ItJntpRbg96wZnHI13FfMEK5JEKHgf6snu406lZ+lj
         yC/NTUktcnBl1K0wCSccZUJsEVQNAzDsAevMvg7uDXlH8tzECctRy4Xs2nZDuUhqpf5L
         +pGSwjNSDJmf4rHvk2sUp4C9/nIncttmwSPMxE1IobIHjmgcHfOpYZc5f8p1m7nX5U2H
         o7U+qesTkvECdvInu2mtj/Zg4PpjI2485VUVhMy2xElgQ2IJLc8rWOqWW28JhZ7Se1KS
         aZAc4u8b8f+tuAU3LPVEx0k3L50U2zqxpT3S7mTdGN6hD3PyHK4TZ1IgWi4rzZH5vu1Z
         HC7w==
X-Gm-Message-State: AB4q+uHGzIztk2pm9cpXlGyu/04RIiSUYaDeLMmSYeQ1G9HdYCRjn04H
	voL6UFCnRgxkpaOsEBZfh0J0KoPLvjc7AppDu0TCPApNfVdhyCtSJFydRkjcK91NB3pSGy5KEEo
	bmixo6bElKg4SzRs=
X-Gm-Gg: AZFdTZdRry5kPpEC1nuSINg0theBZtuCLpAfL/xJivNC07WCo4Wz3m5QXg7d7kTpjS1
	V+gnbWq7XjEXT2370itf961TmPdkGgJ4YX37r6fnFl0X5wAu+G9hw5lzMEBU+UbFmXntrFsFBAi
	dqOw6NtDyRTrJPNuWm7IdPKIfePqNaRFnY8EA5IAIgS5CwtVrBDQaQdhb7rjKuGWiy6XGeqA/am
	xgRNfNecaUnmV1bBvb6xKRZBYJjPDeZbpcuhBatM+3VRyhnaYH6DaE+l2K/ep36ZQFqK7A7D9R5
	uI4QwI+l6sN4jDO5rxN/cBPKCQoCJYn4SuJb6oGHsRcdoH0vGvJ6pNKX4AeBDgGL4Gg1FZ/Nlnc
	T6eVuQfS171xMUf0iLqA8fxwKNNg5zwtFezlL+XOMEF3qNLBDco0zGAsYePC7tzaXswiC6KomtF
	o2RAXuV+nVUqBhkYNmfuxepiOiQWRMakExDWhbhdMvvLIsg4KbbQO2c6l7zVzetA3qWfZRrXK9S
	e1jUTQyYQg6mJLdoMwIm40yAHlm1TOLpnHSkHRLpaTxtXSmyR8DUBGLcHTcgNPndkE9Z5CaSpBV
	bQDGzVgRf7WC0WUK0aCdMoOuCQ/4U0E7kLGUdOEO+FxKluMYWsfGPwOoc1+1OTHP1va+qlhR/MG
	VhpkPAduiUS2kZxz8tPR0Tj1msf9j/t1S7RQ11W9NKH8j1lJI8Dn/7mrvTmKKBUXUVl1JWjHoA9
	FundEQ7Q5hxfbPD2J4/aIRxao1+gF0lIMY6PZrncZLZHQZS/Vuy9vaO4jyHXxZpC1FdbHcTDhFb
	LQgtbREvJV6iUxjbuqYxIuvt/u0JS7i4htUp5t5xFo=
X-Received: by 2002:a05:600c:554e:b0:4bd:c227:de7b with SMTP id 5b1f17b1804b1-4bdc227df82mr9929825e9.12.1797787365813;
        Sun, 20 Dec 2026 09:22:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm125579695e9.14.2026.12.20.09.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:22:45 -0800 (PST)
Date: Sun, 20 Dec 2026 09:22:43 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	leotimmins1974@gmail.com, David Matlack <dmatlack@google.com>,
	Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
Subject: Re: [PATCH] liveupdate: Don't leak FLBs whose files are finished
 before retrieval
Message-ID: <aygO46aH8eN0ROld@chrisdown.name>
References: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
 <sashiko-outbox-280522@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-280522@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Co-developed-by: Pratyush Yadav <pratyush@kernel.org> is missing an
>immediately following Signed-off-by: from Pratyush Yadav.

The tag is really Maybe-co-developed-by-if-Pratyush-wants-that: ;-)

Pratyush, if you're happy to have it could you reply with your S-o-b?
Otherwise I'll just credit your earlier fix in the message.

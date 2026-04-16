<?php

namespace App\Entity;

use App\Repository\ActivityModuleRepository;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Validator\Constraints as Assert;

#[ORM\Entity(repositoryClass: ActivityModuleRepository::class)]
#[ORM\Table(name: 'activity_modules')]
class ActivityModule
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 100)]
    #[Assert\NotBlank]
    private ?string $name = null;

    #[ORM\Column(length: 50, nullable: true)]
    private ?string $emoji = null;

    #[ORM\Column(length: 100, nullable: true)]
    private ?string $supervisorName = null;

    #[ORM\Column(length: 20, options: ['default' => 'ACTIVE'])]
    private string $status = 'ACTIVE';

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getName(): ?string
    {
        return $this->name;
    }

    public function setName(string $name): static
    {
        $this->name = $name;
        return $this;
    }

    public function getEmoji(): ?string
    {
        return $this->emoji;
    }

    public function setEmoji(?string $emoji): static
    {
        $this->emoji = $emoji;
        return $this;
    }

    public function getSupervisorName(): ?string
    {
        return $this->supervisorName;
    }

    public function setSupervisorName(?string $supervisorName): static
    {
        $this->supervisorName = $supervisorName;
        return $this;
    }

    public function getStatus(): string
    {
        return $this->status;
    }

    public function setStatus(string $status): static
    {
        $this->status = $status;
        return $this;
    }

    public function isActive(): bool
    {
        return $this->status === 'ACTIVE';
    }

    public function __toString(): string
    {
        return ($this->emoji ?? '') . ' ' . $this->name;
    }
}
